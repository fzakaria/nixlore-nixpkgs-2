From: "dgliwka" <dgliwka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quart: init at 0.17.0
Date: Sun, 07 Aug 2022 21:56:37 +0000
Message-ID: <168268.rc939727288@nixpkgs.nixlore.dev>
In-Reply-To: <168268.rc939464044@nixpkgs.nixlore.dev>
References: <168268@nixpkgs.nixlore.dev> <168268.rc939464044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168268#discussion_r939727288
X-GitHub-Login: dgliwka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pytest-asyncio
> +  ];
> +
> +  pythonImportsCheck = [ "quart" ];
> +
> +  meta = with lib; {
> +    homepage = "https://pgjones.gitlab.io/quart/";
> +    description = "Python ASGI web microframework";

I have changed it as you suggested. Thanks.
