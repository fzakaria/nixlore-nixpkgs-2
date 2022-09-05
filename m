From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.compdb: init at 0.2.0
Date: Mon, 05 Sep 2022 10:09:09 +0000
Message-ID: <160492.rc962735066@nixpkgs.nixlore.dev>
In-Reply-To: <160492.patch.771332fa6104@nixpkgs.nixlore.dev>
References: <160492@nixpkgs.nixlore.dev> <160492.patch.771332fa6104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160492#discussion_r962735066
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/compdb/default.nix b/pkgs/development/python-modules/compdb/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Sarcasm";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0ssq26hp7590zpygxmbyx5z0mqbcajbk94rwlipymj9qsam9s8wy";
> +  };
> +
> +  checkPhase = ''

Could this be replaced with just adding `checkInputs = [ pytestCheckHook ];`. It should execute the tests automatically
