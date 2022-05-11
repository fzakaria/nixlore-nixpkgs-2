From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtree: 2.0.0 -> 3.1.0
Date: Wed, 11 May 2022 23:36:52 +0000
Message-ID: <172446.rc870831808@nixpkgs.nixlore.dev>
In-Reply-To: <172446.patch.3a71b23011f0@nixpkgs.nixlore.dev>
References: <172446@nixpkgs.nixlore.dev> <172446.patch.3a71b23011f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172446#discussion_r870831808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtree/default.nix b/pkgs/development/tools/misc/libtree/default.nix
> @@ -13,39 +13,25 @@
> [...]
> -    sha256 = "sha256-j54fUwMkX4x4MwL8gMraguK9GqQRBjCC+W6ojFnQdHQ=";
> +    sha256 = "sha256-C5QlQsBL9Als80Tv13ex2XS5Yj50Ht8eDfGYAtnh/HI=";
>    };
>  
> -  patches = [
> -    # add missing include
> -    # https://github.com/haampie/libtree/pull/42
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
