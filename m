From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.sphinx-markdown-parser: init at 0.2.4
Date: Thu, 22 Apr 2021 19:32:14 +0000
Message-ID: <120115.rc618683693@nixpkgs.nixlore.dev>
In-Reply-To: <120115.rc617969996@nixpkgs.nixlore.dev>
References: <120115@nixpkgs.nixlore.dev> <120115.rc617969996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120115#discussion_r618683693
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-markdown-parser/default.nix b/pkgs/development/python-modules/sphinx-markdown-parser/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "sphinx_markdown_parser";
> +  version = "0.2.4";
> +
> +  # PyPi release does not include requirements.txt
> +  src = fetchFromGitHub {
> +    owner = "clayrisser";
> +    repo = "sphinx-markdown-parser";
> +    rev = "2fd54373770882d1fb544dc6524c581c82eedc9e";

Thanks, however this seems to be sadly quite common behavior for python packages.
