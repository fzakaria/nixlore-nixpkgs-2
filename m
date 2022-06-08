From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 08 Jun 2022 16:13:50 +0000
Message-ID: <171577.rc892582963@nixpkgs.nixlore.dev>
In-Reply-To: <171577.rc892060302@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.rc892060302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r892582963
X-GitHub-Login: yrd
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

Oh yeah, then we probably want `[ "aarch64-linux" "x86_64-linux" "aarch64-darwin" "x86_64-darwin" ]`.
