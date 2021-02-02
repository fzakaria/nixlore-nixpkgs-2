From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Tue, 02 Feb 2021 16:10:11 +0000
Message-ID: <104003.rc568728116@nixpkgs.nixlore.dev>
In-Reply-To: <104003.patch.5db1ef1e5314@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.patch.5db1ef1e5314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r568728116
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-nested-routers/default.nix b/pkgs/development/python-modules/drf-nested-routers/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, fetchFromGitHub
> +, setuptools
> +, django
> +, djangorestframework
> +, pytest
> +, pytest-cov
> +, pytest-django
> +, ipdb

```suggestion
, ipdb
, python
```
