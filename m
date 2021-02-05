From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: init at 0.3.1
Date: Fri, 05 Feb 2021 16:13:21 +0000
Message-ID: <110717.rc571081069@nixpkgs.nixlore.dev>
In-Reply-To: <110717.rc563351001@nixpkgs.nixlore.dev>
References: <110717@nixpkgs.nixlore.dev> <110717.rc563351001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110717#discussion_r571081069
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "labgrid-project";
> +    repo = "labgrid";
> +    rev = "v${version}";
> +    sha256 = "0zyf4cpazkxlbd1acmx3i1awi4kpi43g5qdvz41w2ls66h5jwf0f";
> +  };
> +
> +  nativeBuildInputs = [ setuptools_scm ];

Background: We are trying to normalize python package names according to https://www.python.org/dev/peps/pep-0503/#normalized-names.
