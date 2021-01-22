From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Fri, 22 Jan 2021 03:23:52 +0000
Message-ID: <107214.rc562363997@nixpkgs.nixlore.dev>
In-Reply-To: <107214.patch.892998961458@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.patch.892998961458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r562363997
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -252,35 +255,37 @@ rec {
> [...]
>      };
>    };
> 
> -  guruplug = sheevaplug // {
> +  guruplug = lib.recursiveUpdate sheevaplug {
>      # Define `CONFIG_MACH_GURUPLUG' (see
> -    # <http://kerneltrap.org/mailarchive/git-commits-head/2010/5/19/33618>)
> +    # <http://  trap.org/mailarchive/git-commits-head/2010/5/19/33618>)

typo
