From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] create-amis.sh: configure from env and work with ZFS AMIs
Date: Wed, 15 Sep 2021 00:47:46 +0000
Message-ID: <137929.rc708755679@nixpkgs.nixlore.dev>
In-Reply-To: <137929.patch.3988440b124f@nixpkgs.nixlore.dev>
References: <137929@nixpkgs.nixlore.dev> <137929.patch.3988440b124f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137929#discussion_r708755679
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
> @@ -15,18 +15,22 @@
>  # set -x
>  set -euo pipefail
>  
> +var () { true; }

This is soley to improve the semantic in a less verbose way. I could instead do something like `state_dir=${state_dir:-$HOME/amis/ec2-images}`, it just hurt my eyes a bit :sweat_smile:
