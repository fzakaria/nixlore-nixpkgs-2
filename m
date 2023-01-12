From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Thu, 12 Jan 2023 18:00:59 +0000
Message-ID: <210389.rc1068446319@nixpkgs.nixlore.dev>
In-Reply-To: <210389.patch.7d24dc44d675@nixpkgs.nixlore.dev>
References: <210389@nixpkgs.nixlore.dev> <210389.patch.7d24dc44d675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210389#discussion_r1068446319
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix b/pkgs/development/python-modules/poetry-dynamic-versioning/default.nix
> @@ -5,6 +5,7 @@
>  , jinja2
>  , markupsafe
>  , poetry-core
> +, poetry

This will be removed from `pythonPackages`: #209534
