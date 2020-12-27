From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kstars: 3.4.3 -> 3.5.0
Date: Sun, 27 Dec 2020 22:00:31 +0000
Message-ID: <104848.rc549169235@nixpkgs.nixlore.dev>
In-Reply-To: <104848.rc549087974@nixpkgs.nixlore.dev>
References: <104848@nixpkgs.nixlore.dev> <104848.rc549087974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104848#discussion_r549169235
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
> @@ -9,20 +9,20 @@
> [...]
> -    sha256 = "0j5yxg6ay6sic194skz6vjzg6yvrpb3gvypvs0frjrcjbsl1j4f8";
> +    url = "mirror://kde/stable/kstars/kstars-${version}.tar.xz";
> +    sha256 = "0fpkm75abn0hhdhfyvpfl6n0fr7gvw63xhb4hvwdrglhkf2nxam1";
>    };
>  
>    patches = [
> -    ./indi-fix.patch
> +    ./fs-fixes.patch

> I'm also trying to work out a better solution upstream, at which point the patch can simply be removed.

Fair enough.

> An alternative route I didnt go with would be to have an optional buildEnv wrapper for kstars that throws them all in the same prefix, but i feel that the patch is a more simple solution for the time being.

I agree.
