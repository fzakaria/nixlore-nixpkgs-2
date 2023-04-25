From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Tue, 25 Apr 2023 01:18:21 +0000
Message-ID: <227560.rc1175922099@nixpkgs.nixlore.dev>
In-Reply-To: <227560.rc1175763405@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.rc1175763405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1175922099
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -49,6 +49,8 @@ rec {
>      isM68k         = { cpu = { family = "m68k"; }; };
>      isS390         = { cpu = { family = "s390"; }; };
>      isS390x        = { cpu = { family = "s390"; bits = 64; }; };
> +    isLoongArch    = { cpu = { family = "loongson"; }; };
> +    isLoongArch64  = { cpu = { family = "loongson"; bits = 64; }; };

Actually, the family as `loongson` is base on it's `proc/cpuinfo` file`(CPU Family : Loongson-64bit)`, I have no ideas about the info with MIPS processors, but I will be trying to connect with the LoongArch engineer about it.
