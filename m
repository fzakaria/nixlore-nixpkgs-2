From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Fri, 28 May 2021 19:22:37 +0000
Message-ID: <123401.rc641771752@nixpkgs.nixlore.dev>
In-Reply-To: <123401.patch.e16869274f51@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev> <123401.patch.e16869274f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#discussion_r641771752
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -0,0 +1,525 @@
> +{ pkgs

I don't want to bike shed too much, but this should probably go in `pkgs/os-specific/linux`.

Then again, we have darwin packages. Probably relevant for a larger discussion.

cc @vcunat @Mic92 @NeQuissimus (and a bunch of others)
