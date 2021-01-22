From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 22 Jan 2021 10:25:11 +0000
Message-ID: <109393.rc562534279@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r562534279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,73 @@
> [...]
> +        ${./ensure-clef-account} > $out/ensure-clef-account
> +    cp $src/packaging/rules.js $out/packaging/
> +    cp $src/packaging/4byte.json $out/packaging/
> +    chmod +x $out/packaging/clef-service $out/ensure-clef-account
> +    patchShebangs $out/
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
