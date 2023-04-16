From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydruid: init at 0.6.5
Date: Sun, 16 Apr 2023 14:06:48 +0000
Message-ID: <226256.rc1167931292@nixpkgs.nixlore.dev>
In-Reply-To: <226256.patch.7cb94d7c1109@nixpkgs.nixlore.dev>
References: <226256@nixpkgs.nixlore.dev> <226256.patch.7cb94d7c1109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226256#discussion_r1167931292
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydruid/default.nix b/pkgs/development/python-modules/pydruid/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    repo = pname;
> +    owner = "druid-io";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-9+xomjSwWDVHkret/mqAZKWOPFRMvVB3CWtFPzrT81k=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace '"console_scripts": ["pydruid = pydruid.console:main"],' ""

This really should come with a comment.
