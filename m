From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtiofsd: 1.6.1 -> 1.8.0
Date: Tue, 05 Sep 2023 20:37:02 +0000
Message-ID: <253467.rc1316381308@nixpkgs.nixlore.dev>
In-Reply-To: <253467.patch.2ca2346b60f7@nixpkgs.nixlore.dev>
References: <253467@nixpkgs.nixlore.dev> <253467.patch.2ca2346b60f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253467#discussion_r1316381308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/virtiofsd/default.nix b/pkgs/servers/misc/virtiofsd/default.nix
> @@ -2,25 +2,16 @@
> [...]
> -    sha256 = "/KL1LH/3txWrZPjvuYmSkNb93euB+Whd2YofIuf/cMg=";
> +    sha256 = "sha256-tbM2JWoub789s3YanT/lqCKl6JkY+FahSYb+lHvF7W8=";
>    };
>  
> -  patches = [
> -    # fixes SIGSYS when seccomp filtering is on
> -    # https://gitlab.com/virtio-fs/virtiofsd/-/issues/104
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
