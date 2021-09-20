From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python3-eventlib: init at 0.3.0
Date: Mon, 20 Sep 2021 23:01:40 +0000
Message-ID: <138591.rc712571273@nixpkgs.nixlore.dev>
In-Reply-To: <138591.patch.871ab2fff23e@nixpkgs.nixlore.dev>
References: <138591@nixpkgs.nixlore.dev> <138591.patch.871ab2fff23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138591#discussion_r712571273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-eventlib/default.nix b/pkgs/development/python-modules/python3-eventlib/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "python3-eventlib";
> +    rev = version;
> +    sha256 = "sha256-LFW3rCGa7A8tk6SjgYgjkLQ+72GE2WN8wG+XkXYTAoQ=";
> +  };
> +
> +  propagatedBuildInputs = [ zope_interface twisted greenlet ];
> +
> +  dontUseSetuptoolsCheck = true;

Why are tests disabled? Please add a comment.
