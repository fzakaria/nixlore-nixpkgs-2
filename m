From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: cleanup script
Date: Fri, 11 Jun 2021 00:43:40 +0000
Message-ID: <126547.rc649616689@nixpkgs.nixlore.dev>
In-Reply-To: <126547.rc649608540@nixpkgs.nixlore.dev>
References: <126547@nixpkgs.nixlore.dev> <126547.rc649608540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126547#discussion_r649616689
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -60,10 +59,6 @@ while [ "$#" -gt 0 ]; do
>          upgrade=1
>          upgrade_all=1
>          ;;
> -      --repair)
> -        repair=1
> -        extraBuildFlags+=("$i")

No, look below, it still get's captured.

My guess is that someone wanted to do some special logic around this argument specifically, but has since been removed
