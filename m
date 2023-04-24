From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Mon, 24 Apr 2023 20:42:26 +0000
Message-ID: <227560.rc1175763405@nixpkgs.nixlore.dev>
In-Reply-To: <227560.patch.edcad332d938@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.patch.edcad332d938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1175763405
X-GitHub-Login: alyssais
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

Why not call the family "loongarch" as well?  "loongson" suggests it would also include e.g. their MIPS processors, which wouldn't be right.
