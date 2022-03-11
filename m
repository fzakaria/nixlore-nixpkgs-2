From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Fri, 11 Mar 2022 22:57:38 +0000
Message-ID: <162624.rc825178557@nixpkgs.nixlore.dev>
In-Reply-To: <162624@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r825178557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/social-auth-core/coverage.patch b/pkgs/development/python-modules/social-auth-core/coverage.patch
> @@ -0,0 +1,19 @@
> [...]
> +--- a/tox.ini
> ++++ b/tox.ini
> +@@ -12,4 +12,4 @@ deps =
> +   py{36,37,38,39,310}: -rsocial_core/tests/requirements.txt
> + commands =
> +   py{36,37,38,39,310}: pip install -e .[all]
> +-  pytest {posargs:-v --cov=social_core}
> ++  pytest {posargs:-v}

Please use substituteInPlace to make maintenance easier.
