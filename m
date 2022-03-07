From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add ofek
Date: Mon, 07 Mar 2022 05:05:44 +0000
Message-ID: <163088.rc820383475@nixpkgs.nixlore.dev>
In-Reply-To: <163088@nixpkgs.nixlore.dev>
References: <163088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163088#discussion_r820383475
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    packaging
> +    pathspec
> +    pluggy
> +  ] ++ lib.optionals (pythonOlder "3.8") [
> +    importlib-metadata
> +  ] ++ lib.optionals isPy27 [

forgot to put this into my previous review but we would like to remove/minimize python2 packages from nixpkgs so please no new python2 packages
https://github.com/NixOS/nixpkgs/projects/27
