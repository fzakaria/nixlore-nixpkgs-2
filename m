From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Wed, 23 Dec 2020 08:50:11 +0000
Message-ID: <102341.rc547819586@nixpkgs.nixlore.dev>
In-Reply-To: <102341.patch.c19fc81d16cb@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.patch.c19fc81d16cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r547819586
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

Nixpkgs' adb has a proprietary license, not sure whether we could run this test in hydra.
