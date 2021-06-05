From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Sat, 05 Jun 2021 09:45:08 +0000
Message-ID: <102341.rc645969605@nixpkgs.nixlore.dev>
In-Reply-To: <102341.rc547819586@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.rc547819586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r645969605
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/anbox.nix b/nixos/tests/anbox.nix
> @@ -0,0 +1,37 @@
> [...]
> +    ];
> +
> +    test-support.displayManager.auto.user = "alice";
> +
> +    virtualisation.anbox.enable = true;
> +    virtualisation.memorySize = 1500;
> +
> +    programs.adb.enable = true;

https://github.com/NixOS/nixpkgs/pull/124992
