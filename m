From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.typical: init at 2.7.9
Date: Mon, 08 Nov 2021 10:21:41 +0000
Message-ID: <141515.rc744584841@nixpkgs.nixlore.dev>
In-Reply-To: <141515.rc731995260@nixpkgs.nixlore.dev>
References: <141515@nixpkgs.nixlore.dev> <141515.rc731995260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141515#discussion_r744584841
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-typing/default.nix b/pkgs/development/python-modules/future-typing/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "future_typing";
> +    inherit version;
> +    sha256 = "65fdc5034a95db212790fee5e977fb0a2df8deb60dccf3bac17d6d2b1a9bbacd";
> +  };
> +
> +  doCheck = false; # No tests in pypi source

@SuperSandro2000, I have now update comment.
