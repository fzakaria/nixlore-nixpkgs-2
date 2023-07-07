From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-pudb: init at 0.7.0
Date: Fri, 07 Jul 2023 23:04:02 +0000
Message-ID: <242136.rc1256588884@nixpkgs.nixlore.dev>
In-Reply-To: <242136.rc1256579930@nixpkgs.nixlore.dev>
References: <242136@nixpkgs.nixlore.dev> <242136.rc1256579930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242136#discussion_r1256588884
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

This package has tests that are on the github repo but the author doesn't use tags for the release so I would have to hard code the rev to a6b3d2f. Is it ok to use the direct ref? If so I'll update to pull from there and add pytestCheckHook
