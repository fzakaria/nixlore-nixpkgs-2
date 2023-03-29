From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Wed, 29 Mar 2023 07:13:51 +0000
Message-ID: <221129.rc1151488369@nixpkgs.nixlore.dev>
In-Reply-To: <221129.rc1148446760@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.rc1148446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1151488369
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/sunlight-kernels.nix b/pkgs/os-specific/linux/kernel/sunlight-kernels.nix
> @@ -0,0 +1,70 @@
> [...]
> +      HZ = freeform "833";
> +      HZ_833 = yes;
> +      HZ_1000 = no;
> +
> +      SCHEDSTATS = lib.mkOverride 60 yes;
> +    };
> +
> +    extraMeta = {

if you have a readme in the repo that explains what it is etc, that is also fine
