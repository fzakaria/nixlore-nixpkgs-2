From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtile-extras: init at 0.22.1
Date: Fri, 24 Feb 2023 12:22:33 +0000
Message-ID: <215333.rc1116919250@nixpkgs.nixlore.dev>
In-Reply-To: <215333.rc1112789718@nixpkgs.nixlore.dev>
References: <215333@nixpkgs.nixlore.dev> <215333.rc1112789718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215333#discussion_r1116919250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-2dMpGLtwIp7+aoOgYav2SAjaKMiXHmmvsWTBEIMKEW4=";
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  doCheck = false; # do not run tests because it can't find libqtile anyway

Do those tests all fail for similar reasons or are they completely different? Normally we try to group them and then add comments to the groups why those tests failed.
