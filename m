From: "maggicl" <maggicl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autosuspend: init at 3.1.3
Date: Mon, 02 Aug 2021 19:26:40 +0000
Message-ID: <132407.rc681216481@nixpkgs.nixlore.dev>
In-Reply-To: <132407.rc681016756@nixpkgs.nixlore.dev>
References: <132407@nixpkgs.nixlore.dev> <132407.rc681016756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132407#discussion_r681216481
X-GitHub-Login: maggicl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/autosuspend/default.nix b/pkgs/tools/misc/autosuspend/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      pytest
> +      pytest-mock
> +      pytest-httpserver
> +      python-dbusmock
> +      sphinx
> +      sphinx-issues
> +      sphinx-autodoc-typehints
> +      sphinxcontrib_plantuml

I had to edit the entry in `pkgs/top-level/python-packages.nix` and change the underscore in a hyphen there in order to make it work. Running a quick `git grep` shows that no other package in nixpkgs depends on `sphinxcontrib-plantuml`, but still I renamed a package and I would like to make sure it's alright
