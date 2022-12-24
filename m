From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sat, 24 Dec 2022 02:14:32 +0000
Message-ID: <207420.rc1056715021@nixpkgs.nixlore.dev>
In-Reply-To: <207420.patch.342848bb5922@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.patch.342848bb5922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056715021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-fHzQxbQBSEkCFu/ualjzSmIt3SiEa2ktTvIJKPZLT9Q=";
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  propagatedBuildInputs = [ playwright pytest pytest-base-url python-slugify ];

pytest should not be propagated to make it easy overwriteable
