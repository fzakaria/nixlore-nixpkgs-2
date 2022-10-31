From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.lifelines: init at 0.27.4
Date: Mon, 31 Oct 2022 15:41:15 +0000
Message-ID: <193990.rc1009569507@nixpkgs.nixlore.dev>
In-Reply-To: <193990.rc1008929931@nixpkgs.nixlore.dev>
References: <193990@nixpkgs.nixlore.dev> <193990.rc1008929931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193990#discussion_r1009569507
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/formulaic/default.nix b/pkgs/development/python-modules/formulaic/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  nativeBuildInputs = [
> +    git
> +  ];
> +
> +  buildInputs = [

With SETUPTOOLS_SCM_PRETEND_VERSION set, git is no longer necessary.

Thanks.
