From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_xanmod: match features on homepage
Date: Sat, 26 Jun 2021 16:29:08 +0000
Message-ID: <128007.rc659189700@nixpkgs.nixlore.dev>
In-Reply-To: <128007.rc659181630@nixpkgs.nixlore.dev>
References: <128007@nixpkgs.nixlore.dev> <128007.rc659181630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128007#discussion_r659189700
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-xanmod.nix b/pkgs/os-specific/linux/kernel/linux-xanmod.nix
> @@ -15,6 +15,13 @@ buildLinux (args // rec {
>      sha256 = "sha256-eFIWlguU1hnkAgTbRxSMTStq0X7XW4IT1/9XlQSgdMQ=";
>    };
>  
> +  structuredExtraConfig = with lib.kernel; {
> +    PREEMPT = lib.mkForce yes;

Would appreciate it, thanks!
