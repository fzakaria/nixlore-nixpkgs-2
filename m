From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jinja2-git: init at 1.1.0
Date: Fri, 20 Aug 2021 14:09:43 +0000
Message-ID: <134889.rc692977182@nixpkgs.nixlore.dev>
In-Reply-To: <134889.patch.479b48bd4db9@nixpkgs.nixlore.dev>
References: <134889@nixpkgs.nixlore.dev> <134889.patch.479b48bd4db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134889#discussion_r692977182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2_git/default.nix b/pkgs/development/python-modules/jinja2_git/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "wemake-services";
> +    repo = "jinja2-git";
> +    # this is master, we can't patch because of poetry.lock :(
> +    # luckily, there appear to have been zero API changes since then, only
> +    # dependency upgrades

Then we need to set the version number accordingly.
