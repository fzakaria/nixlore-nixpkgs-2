From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiopvpc: init at 2.0.2
Date: Sun, 25 Apr 2021 15:09:02 +0000
Message-ID: <120266.rc619830731@nixpkgs.nixlore.dev>
In-Reply-To: <120266.rc618772169@nixpkgs.nixlore.dev>
References: <120266@nixpkgs.nixlore.dev> <120266.rc618772169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120266#discussion_r619830731
X-GitHub-Login: fabaff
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

Some tests require network access. They are skipped. Let me see if we can increase the number of tests running successfully as there are fixtures present in the repo.

Upstream issue: https://github.com/azogue/aiopvpc/issues/11
