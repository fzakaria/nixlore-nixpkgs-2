From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betterproto: init at 2.0.0b5
Date: Wed, 24 Aug 2022 21:43:27 +0000
Message-ID: <187533.rc954325254@nixpkgs.nixlore.dev>
In-Reply-To: <187533.rc954320766@nixpkgs.nixlore.dev>
References: <187533@nixpkgs.nixlore.dev> <187533.rc954320766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187533#discussion_r954325254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +, poetry-core
> +, grpclib
> +, python-dateutil
> +, dataclasses
> +, black
> +, jinja2
> +, isort
> +, python3

This would mix python versions when python39 would be used.
