From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.testrail-api: init at 1.12.0
Date: Tue, 14 Mar 2023 00:36:51 +0000
Message-ID: <220390.rc1134751202@nixpkgs.nixlore.dev>
In-Reply-To: <220390.patch.75b977a43a48@nixpkgs.nixlore.dev>
References: <220390@nixpkgs.nixlore.dev> <220390.patch.75b977a43a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220390#discussion_r1134751202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pytestrail/default.nix b/pkgs/development/python-modules/pytest-pytestrail/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pytest

We never propagate pytest because it makes overwriting it hard. Please move it to buildInputs
