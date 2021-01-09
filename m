From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrangle: 2017-02-22 -> 0.1.1
Date: Sat, 09 Jan 2021 16:55:07 +0000
Message-ID: <108869.rc554447744@nixpkgs.nixlore.dev>
In-Reply-To: <108869.patch.b0ff7414c27a@nixpkgs.nixlore.dev>
References: <108869@nixpkgs.nixlore.dev> <108869.patch.b0ff7414c27a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108869#discussion_r554447744
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/libstrangle/default.nix b/pkgs/tools/X11/libstrangle/default.nix
> @@ -1,14 +1,16 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "libstrangle";
> -  version = "2017-02-22";
> +  version = "0.1.1";
>  
> -  src = fetchFromGitHub {
> -    owner = "milaq";
> +  buildInputs = [ libGL xorg.libX11 ];

```suggestion
  buildInputs = [ libGL libX11 ];
```
