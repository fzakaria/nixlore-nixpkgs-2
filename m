From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.quart: init at 0.15.1
Date: Sat, 10 Jul 2021 18:36:14 +0000
Message-ID: <129864.rc667371190@nixpkgs.nixlore.dev>
In-Reply-To: <129864@nixpkgs.nixlore.dev>
References: <129864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129864#discussion_r667371190
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pytest-sugar
> +  ];
> +
> +  pythonImportsCheck = [ "quart" ];
> +
> +  meta = with lib; {
> +    homepage = "https://pgjones.gitlab.io/quart/";
> +    description = "An asyncio reimplementation of the popular Flask microframework API";

I would suggest to not mention `flask`. Perhaps something like:

```suggestion
    description = "Python ASGI web microframework";
```
