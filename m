From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add integration tests for terminal emulators
Date: Sun, 20 Mar 2022 03:34:02 +0000
Message-ID: <103733.rc830554018@nixpkgs.nixlore.dev>
In-Reply-To: <103733.patch.694862304bf1@nixpkgs.nixlore.dev>
References: <103733@nixpkgs.nixlore.dev> <103733.patch.694862304bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103733#discussion_r830554018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -91,6 +92,8 @@ buildPythonApplication rec {
>      })
>    ];
>  
> +  passthru.tests.test = nixosTests.terminal-emulators.kitty;
> +

Please move this after line 180 where it would be commonly expected.
