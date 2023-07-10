From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-pudb: init at 0.7.0
Date: Mon, 10 Jul 2023 15:51:50 +0000
Message-ID: <242136.rc1258466649@nixpkgs.nixlore.dev>
In-Reply-To: <242136.rc1256579930@nixpkgs.nixlore.dev>
References: <242136@nixpkgs.nixlore.dev> <242136.rc1256579930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242136#discussion_r1258466649
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-pudb/default.nix b/pkgs/development/python-modules/pytest-pudb/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  buildInputs = [ pytest ];
> +
> +  propagatedBuildInputs = [ pudb ];
> +
> +  pythonImportsCheck = [ "pytest_pudb" ];
> +

Perfect, I've updated to to grab from github and run tests.
