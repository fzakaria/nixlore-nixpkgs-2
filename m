From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build offline documentation of python3.pkgs.pydantic
Date: Mon, 30 May 2022 01:57:32 +0000
Message-ID: <175349.rc884366892@nixpkgs.nixlore.dev>
In-Reply-To: <175349.patch.19ceefe041d6@nixpkgs.nixlore.dev>
References: <175349@nixpkgs.nixlore.dev> <175349.patch.19ceefe041d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175349#discussion_r884366892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-exclude/default.nix b/pkgs/development/python-modules/mkdocs-exclude/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  # Attempt to import "mkdocs_exclude" module in stand-alone mode fails:
> +  #
> +  #    module 'mkdocs.config' has no attribute 'config_options'
> +  #
> +  # It works fine when actually used to build documentation of "pydantic",
> +  # though. That is probably the reason why all other plugins use "mkdocs" in
> +  # "pythonImportsCheck" instead of, e.g "mkdocs_exclude".

Those should all be removed because they only test the mkdocs dependency.
