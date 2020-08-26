From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viewnior: 1.6 -> 1.7 & change upstream
Date: Wed, 26 Aug 2020 16:42:35 +0000
Message-ID: <96319.rc477440320@nixpkgs.nixlore.dev>
In-Reply-To: <96319.patch.c565facd9d68@nixpkgs.nixlore.dev>
References: <96319@nixpkgs.nixlore.dev> <96319.patch.c565facd9d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96319#discussion_r477440320
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/viewnior/default.nix b/pkgs/applications/graphics/viewnior/default.nix
> @@ -1,18 +1,24 @@
> [...]
>      repo = "Viewnior";
>      rev = "${pname}-${version}";
> -    sha256 = "06ppv3r85l3id4ij6h4y5fgm3nib2587fdrdv9fccyi75zk7fs0p";
> +    sha256 = "0y4hk3vq8psba5k615w18qj0kbdfp5w0lm98nv5apy6hmcpwfyig";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook ];
> +    nativeBuildInputs = [

nit
```suggestion
  nativeBuildInputs = [
```
