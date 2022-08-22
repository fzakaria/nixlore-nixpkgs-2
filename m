From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quart: init at 0.17.0
Date: Mon, 22 Aug 2022 11:40:42 +0000
Message-ID: <168268.rc951335667@nixpkgs.nixlore.dev>
In-Reply-To: <168268.rc944985643@nixpkgs.nixlore.dev>
References: <168268@nixpkgs.nixlore.dev> <168268.rc944985643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168268#discussion_r951335667
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    itsdangerous
> +    pytest-asyncio
> +  ];
> +
> +  pythonImportsCheck = [ "quart" ];
> +
> +  meta = with lib; {
> +    homepage = "https://pgjones.gitlab.io/quart/";

As @pbsds mentioned, we can move this PR to 0.18.0. It requires `Werkzeug >= 2.2.0`, but that is [already merged to staging](https://github.com/NixOS/nixpkgs/pull/187000), so I think it shouldn't be an issue if we make this PR target the `staging` branch.
