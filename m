From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 08 Jun 2022 15:44:50 +0000
Message-ID: <171577.rc892551380@nixpkgs.nixlore.dev>
In-Reply-To: <171577.rc892060302@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.rc892060302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r892551380
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    "playwright"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python version of the Playwright testing and automation library";
> +    homepage = "https://github.com/microsoft/playwright-python/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ techknowlogick ];

Yeah, I held off on windows as I have no way of testing it, and if someone has desire for it in future I can add it in later and work with them to ensure everything works on their OS.
