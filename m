From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytest-helpers-namespace: add missing dependency
Date: Fri, 30 Apr 2021 01:59:16 +0000
Message-ID: <121122.rc623534749@nixpkgs.nixlore.dev>
In-Reply-To: <121122.rc623527972@nixpkgs.nixlore.dev>
References: <121122@nixpkgs.nixlore.dev> <121122.rc623527972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121122#discussion_r623534749
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1z5rsmqgin98m6ihy1ww42fxxr6jb4hzldn8vlc9ssv7sawdz8vz";
> +  };
> +
> +  natibeBuildInputs = [ setuptools-git ];

Hah, yep, confirmed! Will fix up. Sorry for the mess, have been trying to patch this up in between doing a bunch of other things.
