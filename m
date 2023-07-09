From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] vimPlugins.chadtree: add python dependencies
Date: Sun, 09 Jul 2023 12:47:57 +0000
Message-ID: <241834.rc1257477420@nixpkgs.nixlore.dev>
In-Reply-To: <241834.rc1257336563@nixpkgs.nixlore.dev>
References: <241834@nixpkgs.nixlore.dev> <241834.rc1257336563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241834#discussion_r1257477420
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/std2/default.nix b/pkgs/development/python-modules/std2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "ms-jpq";
> +    repo = "std2";
> +    rev = "1080b7b657f75352481808a906939d16b6d956a1";
> +    fetchSubmodules = false;
> +    hash = "sha256-shAuCZvyFGrW26uTnNeyvlAIABb1d9oeKpk9hQbtuEQ=";
> +  };
> +
> +  propagatedBuildInputs = [ setuptools ];

Yes, it doesn't build without.
It only works with both `format = "pyproject"` and `propagatedBuildInputs = [ setuptools ];`.
