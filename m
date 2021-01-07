From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/anbox: use mainline drivers when available
Date: Thu, 07 Jan 2021 04:47:31 +0000
Message-ID: <102341.rc553106918@nixpkgs.nixlore.dev>
In-Reply-To: <102341.rc547819586@nixpkgs.nixlore.dev>
References: <102341@nixpkgs.nixlore.dev> <102341.rc547819586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102341#discussion_r553106918
X-GitHub-Login: mvnetbiz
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

Will that just cause an evaluation error or any other problems? I am assuming it is still okay to keep the test here.
