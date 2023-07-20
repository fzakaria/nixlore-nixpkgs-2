From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pydantic: 1.10.9 -> 2.0.3
Date: Thu, 20 Jul 2023 23:36:15 +0000
Message-ID: <244564.rc1270099212@nixpkgs.nixlore.dev>
In-Reply-To: <244564.patch.250768e7f76e@nixpkgs.nixlore.dev>
References: <244564@nixpkgs.nixlore.dev> <244564.patch.250768e7f76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244564#discussion_r1270099212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -1,138 +1,73 @@
> [...]
> +  email-validator,
> +  pythonOlder,
> +  pytestCheckHook,
> +  dirty-equals,
> +  pytest-examples,
> +  pytest-mock,
> +  faker,
>  }:

Can you keep the old formatting to make the diff smaller?
