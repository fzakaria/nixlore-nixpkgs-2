From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-contrib: switch source to new separate repo
Date: Wed, 09 Aug 2023 19:59:20 +0000
Message-ID: <247578.rc1289131858@nixpkgs.nixlore.dev>
In-Reply-To: <247578.rc1288992831@nixpkgs.nixlore.dev>
References: <247578@nixpkgs.nixlore.dev> <247578.rc1288992831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247578#discussion_r1289131858
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -14,13 +14,21 @@
>  , python3Packages
>  }:
>  
> +let
> +  version = "unstable-2023-06-30";

oh, i dislike this just on the basis of the version string being ugly

but yea, with this repo hosting several things, having them declare versions seems like more trouble than it's worth
