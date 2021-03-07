From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pure-cdb: init at 3.1.1
Date: Sun, 07 Mar 2021 17:56:41 +0000
Message-ID: <115333.rc589065126@nixpkgs.nixlore.dev>
In-Reply-To: <115333.rc589050290@nixpkgs.nixlore.dev>
References: <115333@nixpkgs.nixlore.dev> <115333.rc589050290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115333#discussion_r589065126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pure-cdb/default.nix b/pkgs/development/python-modules/pure-cdb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "3.1.1";
> +
> +  # Archive on pypi has no tests.
> +  src = builtins.fetchGit {
> +    url = "https://github.com/bbayles/python-pure-cdb";
> +    rev = "a1f496a95b892c1304e637fb352f663c65eb2655";
> +  };
> +

It can download tarballs instead of using git.
