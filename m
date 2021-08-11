From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octoprint: 1.5.3 -> 1.6.1
Date: Wed, 11 Aug 2021 09:33:28 +0000
Message-ID: <132164.rc686663951@nixpkgs.nixlore.dev>
In-Reply-To: <132164.rc685529240@nixpkgs.nixlore.dev>
References: <132164@nixpkgs.nixlore.dev> <132164.rc685529240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132164#discussion_r686663951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/immutabledict/default.nix b/pkgs/development/python-modules/immutabledict/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0ylnddj3x1zvak4fp69bk2c56k3zbfgrf2q5jk9kvlj61zrvhgv7";
> +  };
> +
> +  # No tests in PyPI archive
> +  doCheck = false;
> +
> +  meta = with lib; {

We won't accept packages without maintainers.
