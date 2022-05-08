From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: 2.34-115 -> 2.35-30
Date: Sun, 08 May 2022 21:09:56 +0000
Message-ID: <165979.rc867542067@nixpkgs.nixlore.dev>
In-Reply-To: <165979.rc867527782@nixpkgs.nixlore.dev>
References: <165979@nixpkgs.nixlore.dev> <165979.rc867527782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165979#discussion_r867542067
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -62,14 +62,14 @@ stdenv.mkDerivation ({
> [...]
> +          $ git show --minimal --reverse glibc-2.35.. | gzip -9n --rsyncable - > 2.35-master.patch.gz
>  
>           To compare the archive contents zdiff can be used.
> -          $ zdiff -u 2.34-master.patch.gz ../nixpkgs/pkgs/development/libraries/glibc/2.34-master.patch.gz
> +          $ zdiff -u 2.35-master.patch.gz ../nixpkgs/pkgs/development/libraries/glibc/2.35-master.patch.gz
>         */
> -      ./2.34-master.patch.gz
> +      ./2.35-master.patch.gz

Doesn't work. Can't `fetchpatch` while bootstrapping.
