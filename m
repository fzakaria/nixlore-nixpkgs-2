From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Fri, 19 May 2023 21:22:23 +0000
Message-ID: <232557.rc1199411389@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1198614371@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1198614371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1199411389
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  checkInputs = [
> +    pytest
> +    pytest-asyncio
> +    pytest-cov
> +    pytest-randomly
> +    mock
> +  ];

Moved everything to `nativeCheckInputs`. There is a very specific direct dependency on pytest, so that was included.
