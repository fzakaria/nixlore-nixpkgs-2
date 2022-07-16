From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] strictdoc: init at 0.0.26
Date: Sat, 16 Jul 2022 21:50:01 +0000
Message-ID: <163964.rc922724548@nixpkgs.nixlore.dev>
In-Reply-To: <163964.patch.ddd6313bff58@nixpkgs.nixlore.dev>
References: <163964@nixpkgs.nixlore.dev> <163964.patch.ddd6313bff58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163964#discussion_r922724548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +, python3
> +, fetchFromGitHub
> +, mkdocs
> +, twine
> +, arpeggio
> +, click
> +, future
> +, setuptools # for pkg_resources

```suggestion
, setuptools
```
