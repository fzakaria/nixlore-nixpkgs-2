From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Handover between the systemds directly
Date: Mon, 04 Apr 2022 15:44:06 +0000
Message-ID: <167168.rc841889145@nixpkgs.nixlore.dev>
In-Reply-To: <167168.patch.3df2691e6b55@nixpkgs.nixlore.dev>
References: <167168@nixpkgs.nixlore.dev> <167168.patch.3df2691e6b55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167168#discussion_r841889145
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -47,6 +55,9 @@ fi
>  
>  
>  echo "booting system configuration $systemConfig" > /dev/kmsg
> +if [ "${IN_NIXOS_SYSTEMD_STAGE1:-}" = 1 ]; then

if else?
