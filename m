From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofer: init at 2.30b
Date: Mon, 18 Jan 2021 11:11:13 +0000
Message-ID: <100171.rc559489728@nixpkgs.nixlore.dev>
In-Reply-To: <100171@nixpkgs.nixlore.dev>
References: <100171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100171#discussion_r559489728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gofer/default.nix b/pkgs/development/compilers/gofer/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  hardeningDisable = [ "format" ];
> +
> +  src = fetchurl {
> +    url = "http://web.cecs.pdx.edu/\~mpj/goferarc/gofer${builtins.replaceStrings [ "." ] [ "" ] version}.tar.gz";
> +    sha256 = "1lfggpchx4v7adlgn2d02f4ywx8dijr5lzp0w619slprxi0pxfbz";
> +  };
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
