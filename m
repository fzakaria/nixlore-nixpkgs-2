From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oslo-db: 12.3.1 -> 14.0.0
Date: Sun, 10 Sep 2023 11:20:59 +0000
Message-ID: <253878.rc1320750655@nixpkgs.nixlore.dev>
In-Reply-To: <253878.patch.80dd17641347@nixpkgs.nixlore.dev>
References: <253878@nixpkgs.nixlore.dev> <253878.patch.80dd17641347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253878#discussion_r1320750655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-db/default.nix b/pkgs/development/python-modules/oslo-db/default.nix
> @@ -2,44 +2,48 @@
> [...]
>      oslo-config
>      oslo-context
>      oslo-utils
>      sqlalchemy
> -    sqlalchemy-migrate
> +    stevedore
>      testresources
>      testscenarios

something for another PR: we should move those to checkInputs
