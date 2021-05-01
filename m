From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiopvpc: init at 2.0.2
Date: Sat, 01 May 2021 18:20:51 +0000
Message-ID: <120266.rc624546081@nixpkgs.nixlore.dev>
In-Reply-To: <120266.rc618772169@nixpkgs.nixlore.dev>
References: <120266@nixpkgs.nixlore.dev> <120266.rc618772169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120266#discussion_r624546081
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiopvpc/default.nix b/pkgs/development/python-modules/aiopvpc/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    async-timeout
> +  ];
> +
> +  checkInputs = [
> +    pytest-asyncio
> +    pytest-timeout
> +    pytestCheckHook
> +  ];

Anything left to do here before merging?
