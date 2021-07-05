From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Mon, 05 Jul 2021 11:12:27 +0000
Message-ID: <127000.rc663848066@nixpkgs.nixlore.dev>
In-Reply-To: <127000.patch.a1e75a9ab494@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev> <127000.patch.a1e75a9ab494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#discussion_r663848066
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydes/default.nix b/pkgs/development/python-modules/pydes/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "twhiteman";
> +    repo = "pyDes";
> +    rev = "e988a5ffc9abb8010fc75dba54904d1c5dbe83db";
> +    sha256 = "0sic8wbyk5azb4d4m6zbc96lfqcw8s2pzcv9nric5yqc751613ww";
> +  };
> +
> +  checkPhase = "python test_pydes.py";

You should use `${python.interpreter}`.
