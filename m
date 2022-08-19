From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-swagger-ui-tag: init at 0.4.0
Date: Fri, 19 Aug 2022 12:16:16 +0000
Message-ID: <187080.rc950128500@nixpkgs.nixlore.dev>
In-Reply-To: <187080.patch.52487697902c@nixpkgs.nixlore.dev>
References: <187080@nixpkgs.nixlore.dev> <187080.patch.52487697902c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187080#discussion_r950128500
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, beautifulsoup4
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mkdocs-swagger-ui-tag";
> +  version = "0.4.0";
> +
> +  disabled = !isPy3k;

Since we don't package python 2 anymore, is this still required?
