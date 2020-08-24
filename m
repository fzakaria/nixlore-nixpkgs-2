From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: init at 0.15.5.0
Date: Mon, 24 Aug 2020 18:27:16 +0000
Message-ID: <96151.rc475812180@nixpkgs.nixlore.dev>
In-Reply-To: <96151.rc475434078@nixpkgs.nixlore.dev>
References: <96151@nixpkgs.nixlore.dev> <96151.rc475434078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96151#discussion_r475812180
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pipx";
> +  version = "0.15.5.0";
> +
> +  # pypi tarball doesn't contain tests but we have no reason to fetch from github
> +  # because tests require venv (https://github.com/pipxproject/pipx/blob/master/tests/helpers.py#L10)

I made a video https://www.youtube.com/watch?v=jXd-hkP4xnU which might help with packing python applications within nixpkgs
