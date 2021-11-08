From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocron: init at 1.7
Date: Mon, 08 Nov 2021 07:16:05 +0000
Message-ID: <145003.rc744454692@nixpkgs.nixlore.dev>
In-Reply-To: <145003.patch.f2ee944cc11b@nixpkgs.nixlore.dev>
References: <145003@nixpkgs.nixlore.dev> <145003.patch.f2ee944cc11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145003#discussion_r744454692
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocron/default.nix b/pkgs/development/python-modules/aiocron/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytest
> +    pytest-cov
> +    tzlocal
> +  ];
> +
> +  checkPhase = ''
> +    pytest tests/
> +  '';

This could probably be remove if you switch `pytest` to `pytestCheckHook` on line 25.
