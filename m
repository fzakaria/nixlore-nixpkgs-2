From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Sat, 21 Aug 2021 18:05:55 +0000
Message-ID: <131618.rc693384015@nixpkgs.nixlore.dev>
In-Reply-To: <131618.rc693304974@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.rc693304974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r693384015
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -4,7 +4,7 @@
>  
>  { nixpkgs ? { outPath = (import ../lib).cleanSource ./..; revCount = 56789; shortRev = "gfedcba"; }
>  , stableBranch ? false
> -, supportedSystems ? [ "x86_64-linux" ] # no i686-linux
> +, supportedSystems ? [ "x86_64-linux" "aarch64-linux" ] # no i686-linux

Ok, I intend to drop that commit before rebasing onto staging anyway. I'll fix the name if we need another revision of these patches.
