From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.lifelines: init at 0.27.4
Date: Thu, 08 Dec 2022 15:37:44 +0000
Message-ID: <193990.rc1043500280@nixpkgs.nixlore.dev>
In-Reply-To: <193990.rc1040075546@nixpkgs.nixlore.dev>
References: <193990@nixpkgs.nixlore.dev> <193990.rc1040075546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193990#discussion_r1043500280
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/formulaic/default.nix b/pkgs/development/python-modules/formulaic/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "matthewwardrop";
> +    repo = "formulaic";
> +    rev = "v${version}";
> +    sha256 = "1ql41wrs198gxkdg0agg5pibsffigf0s8sj1x90gm0ydz9mb8f5x";

Thanks.
