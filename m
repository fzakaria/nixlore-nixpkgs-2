From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Sat, 19 Nov 2022 00:37:01 +0000
Message-ID: <193783.rc1026994387@nixpkgs.nixlore.dev>
In-Reply-To: <193783.rc1024651102@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev> <193783.rc1024651102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#discussion_r1026994387
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-arango/default.nix b/pkgs/development/python-modules/python-arango/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    rev = version;
> +    sha256 = "0qyf2vc95ah6zscim3ra9ifn3lzjh845681dnlcj0q84d3z14510";
> +  };
> +
> +  # arangodb is compiled only for particular target architectures
> +  # (i.e. "haswell"). Thus, these tests may not pass reproducibly,
> +  # failing with: `166: Illegal instruction` if not run on arangodb's
> +  # specified architecture.

I would like to do that, but I don't know how. How would you go about it?
