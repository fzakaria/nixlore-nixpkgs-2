From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Tue, 04 Jul 2023 13:31:35 +0000
Message-ID: <241386.rc1252036682@nixpkgs.nixlore.dev>
In-Reply-To: <241386.r1512901113@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev> <241386.r1512901113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#discussion_r1252036682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xontrib-whole-word-jumping/remove-xonsh-dependency.patch b/pkgs/development/python-modules/xontrib-whole-word-jumping/remove-xonsh-dependency.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -13,7 +13,7 @@ classifiers = [
> +     "Topic :: Terminals",
> + ]
> + requires-python = ">=3.8"
> +-dependencies = ["xonsh>=0.12.5", "prompt_toolkit>=3.0.29"]
> ++dependencies = ["prompt_toolkit>=3.0.29"]

Please use substituteInPlace instead so we can avoid rebasing the patch
