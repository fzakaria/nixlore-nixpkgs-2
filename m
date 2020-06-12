From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.duecredit: init at 0.8.0
Date: Fri, 12 Jun 2020 18:36:42 +0000
Message-ID: <89971.rc439583202@nixpkgs.nixlore.dev>
In-Reply-To: <89971.rc439535776@nixpkgs.nixlore.dev>
References: <89971@nixpkgs.nixlore.dev> <89971.rc439535776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89971#discussion_r439583202
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ rnc2rng ];
> +
> +  propagatedBuildInputs = [ lxml ];
> +
> +  checkInputs = [ nose git ];
> +  checkPhase = "nosetests tests";
> +  doCheck = false;  # seems to want a Git repository, but fetchgit with leaveDotGit also fails

Done, thanks.
