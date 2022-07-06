From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_gssapi: 8.4p1 -> 9.0p1
Date: Wed, 06 Jul 2022 12:10:11 +0000
Message-ID: <180330.rc914762347@nixpkgs.nixlore.dev>
In-Reply-To: <180330.patch.da4c6be0187a@nixpkgs.nixlore.dev>
References: <180330@nixpkgs.nixlore.dev> <180330.patch.da4c6be0187a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180330#discussion_r914762347
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -47,32 +47,24 @@ in
> [...]
>      src = fetchurl {
>        url = "mirror://openbsd/OpenSSH/portable/openssh-${version}.tar.gz";
> -      sha256 = "091b3pxdlj47scxx6kkf4agkx8c8sdacdxx8m1dw1cby80pd40as";
> +      sha256 = "12m2f9czvgmi7akp7xah6y7mrrpi280a3ksk47iwr7hy2q1475q3";
>      };
>  
>      extraPatches = [
> -      ./ssh-keysign-8.4.patch

I think this is the last variant/package using the `ssh-keysign-8.4.patch` (and maybe `ssh-copy-id-fix-eof.patch`) files, so you can go ahead and remove those.
