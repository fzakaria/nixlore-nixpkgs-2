From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:54:13 +0000
Message-ID: <104849.rc559749457@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.3fb92ca70b47@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.3fb92ca70b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559749457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/pigz/default.nix b/pkgs/tools/compression/pigz/default.nix
> @@ -1,31 +1,27 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm755 pigz "$out/bin/pigz"
> +    install -Dm755 pigz.1 "$out/share/man/man1/pigz.1"
> +    install -Dm755 pigz.pdf "$out/share/doc/pigz/pigz.pdf"
>    '';
>  
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
