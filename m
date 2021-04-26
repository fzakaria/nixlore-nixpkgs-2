From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucklespring: init at 2021-01-21
Date: Mon, 26 Apr 2021 01:03:16 +0000
Message-ID: <110454.rc619913472@nixpkgs.nixlore.dev>
In-Reply-To: <110454.patch.18ebebd35ed2@nixpkgs.nixlore.dev>
References: <110454@nixpkgs.nixlore.dev> <110454.patch.18ebebd35ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110454#discussion_r619913472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bucklespring/default.nix b/pkgs/applications/audio/bucklespring/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    install -D ./buckle.desktop $out/share/applications/buckle.desktop
> +    install -D ./buckle $out/bin/buckle
> +    wrapProgram $out/bin/buckle --add-flags "-p $out/share/wav"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
