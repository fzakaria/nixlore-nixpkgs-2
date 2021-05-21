From: "dgliwka" <dgliwka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.hypercorn: init at 0.11.2
Date: Fri, 21 May 2021 16:30:43 +0000
Message-ID: <123697.rc637054984@nixpkgs.nixlore.dev>
In-Reply-To: <123697.rc635522548@nixpkgs.nixlore.dev>
References: <123697@nixpkgs.nixlore.dev> <123697.rc635522548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123697#discussion_r637054984
X-GitHub-Login: dgliwka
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

Since I could not manage to push code to this pr I opened new one, that complies with CONTRIBUTING.md. Thank you for your help.
https://github.com/NixOS/nixpkgs/pull/123905
