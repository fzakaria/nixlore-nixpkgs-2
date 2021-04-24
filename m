From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.sphinx-markdown-parser: init at 0.2.4
Date: Sat, 24 Apr 2021 07:18:01 +0000
Message-ID: <120115.rc619603289@nixpkgs.nixlore.dev>
In-Reply-To: <120115.rc617969996@nixpkgs.nixlore.dev>
References: <120115@nixpkgs.nixlore.dev> <120115.rc617969996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120115#discussion_r619603289
X-GitHub-Login: SuperSandro2000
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

Can you add a comment that this rev is the release one? Otherwise another reviewer might request that the version number ist changed to unstable-XXXX-XX-XX.
