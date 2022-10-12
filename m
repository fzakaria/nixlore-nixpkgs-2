From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 12 Oct 2022 05:53:17 +0000
Message-ID: <184511.rc993023646@nixpkgs.nixlore.dev>
In-Reply-To: <184511.rc985148248@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev> <184511.rc985148248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#discussion_r993023646
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,247 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "microsoft";
> +    repo = "playwright-python";
> +    rev = "v${version}";
> +    sha256 = "sha256-K9hVTGGqTx3tTjGrwcLQisp3gq/lLJ/Y0GLDZcikSzw=";
> +    leaveDotGit = true;

Yeah, `setuptools-scm` needs it
