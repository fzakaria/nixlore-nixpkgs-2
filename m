From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytest-pudb: init at 0.7.0
Date: Fri, 07 Jul 2023 23:36:54 +0000
Message-ID: <242136.rc1256610476@nixpkgs.nixlore.dev>
In-Reply-To: <242136.rc1256579930@nixpkgs.nixlore.dev>
References: <242136@nixpkgs.nixlore.dev> <242136.rc1256579930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242136#discussion_r1256610476
X-GitHub-Login: natsukium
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

Oh, I missed the test file.
I don't think it's a problem to hardcode the git hash like this since we do that sometimes.
This package already has an [issue](https://github.com/wronglink/pytest-pudb/issues/24), so it would be better to mention it.
