From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Thu, 08 Dec 2022 22:32:20 +0000
Message-ID: <172237.rc1043885892@nixpkgs.nixlore.dev>
In-Reply-To: <172237.patch.aac4134f430f@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev> <172237.patch.aac4134f430f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#discussion_r1043885892
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bootspec.nix b/nixos/tests/bootspec.nix
> @@ -0,0 +1,143 @@
> [...]
> +        grub
> +        uefi
> +      ];
> +    };
> +
> +    testScript = ''
> +      machine.start()
> +      machine.wait_for_unit("multi-user.target")

This test hangs on my system.
