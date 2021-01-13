From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-parse: init at 1.2.0
Date: Wed, 13 Jan 2021 02:29:43 +0000
Message-ID: <107506.rc556223363@nixpkgs.nixlore.dev>
In-Reply-To: <107506.patch.047e73534dbd@nixpkgs.nixlore.dev>
References: <107506@nixpkgs.nixlore.dev> <107506.patch.047e73534dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107506#discussion_r556223363
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pe-parse/default.nix b/pkgs/development/libraries/pe-parse/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/dump-pe ../test/assets/example.exe
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
