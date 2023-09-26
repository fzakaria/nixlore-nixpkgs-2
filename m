From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] migra: init at 3.0.1647431138
Date: Tue, 26 Sep 2023 17:56:15 +0000
Message-ID: <253004.rc1337591608@nixpkgs.nixlore.dev>
In-Reply-To: <253004.rc1327984443@nixpkgs.nixlore.dev>
References: <253004@nixpkgs.nixlore.dev> <253004.rc1327984443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253004#discussion_r1337591608
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schemainspect/sql_import.patch b/pkgs/development/python-modules/schemainspect/sql_import.patch
> @@ -0,0 +1,18 @@
> [...]
> +
> + repository = "https://github.com/djrobstep/schemainspect"
> + homepage = "https://github.com/djrobstep/schemainspect"
> +
> ++
> + [tool.poetry.dependencies]
> + python = ">=3.7,<4"
> + sqlalchemy = "*"

Okay, I've submitted the patch in https://github.com/djrobstep/schemainspect/pull/87
