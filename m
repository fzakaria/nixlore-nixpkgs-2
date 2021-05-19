From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.hypercorn: init at 0.11.2
Date: Wed, 19 May 2021 19:23:07 +0000
Message-ID: <123697.rc635522746@nixpkgs.nixlore.dev>
In-Reply-To: <123697.rc635522548@nixpkgs.nixlore.dev>
References: <123697@nixpkgs.nixlore.dev> <123697.rc635522548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123697#discussion_r635522746
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypercorn/default.nix b/pkgs/development/python-modules/hypercorn/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ wsproto toml h2 priority ]
> +  ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
> +
> +  checkInputs = [ tox ];
> +
> +  checkPhase = "tox -e py37,py38,py39 -s";

please run the code which they tell tox to run.
