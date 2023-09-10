From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Linux kernel updates 2023-09-06
Date: Sun, 10 Sep 2023 19:46:41 +0000
Message-ID: <253991.rc1320851367@nixpkgs.nixlore.dev>
In-Reply-To: <253991.rc1320794670@nixpkgs.nixlore.dev>
References: <253991@nixpkgs.nixlore.dev> <253991.rc1320794670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253991#discussion_r1320851367
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-6.5.nix b/pkgs/os-specific/linux/kernel/linux-6.5.nix
> @@ -3,7 +3,7 @@
>  with lib;
>  
>  buildLinux (args // rec {
> -  version = "6.5.1";

> You changed the version, but not the hash.

Yeah, for some reason the update script broke and even though I look through the diff before pushing I missed it this time, sorry :facepalm: 

@K900 already fixed master, unless someone's faster, I'd cherry-pick their commit onto the backport PR tomorrow. Until then it stays a draft.
