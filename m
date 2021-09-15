From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] create-amis.sh: configure from env and work with ZFS AMIs
Date: Wed, 15 Sep 2021 00:45:57 +0000
Message-ID: <137929.rc708755098@nixpkgs.nixlore.dev>
In-Reply-To: <137929.patch.3988440b124f@nixpkgs.nixlore.dev>
References: <137929@nixpkgs.nixlore.dev> <137929.patch.3988440b124f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137929#discussion_r708755098
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
> @@ -15,18 +15,22 @@
> [...]
>           us-east-1 us-east-2 us-west-1 us-west-2
>           ca-central-1
>           ap-southeast-1 ap-southeast-2 ap-northeast-1 ap-northeast-2
>           ap-south-1 ap-east-1
> -         sa-east-1)
> +         sa-east-1}
> +
> +regions=($regions)

This may not be strictly necessary, but I didn't want to risk a breakage.
