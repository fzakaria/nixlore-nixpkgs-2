From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hledger-utils: init at 1.12.1 (also init so far unpackaged dependencies)
Date: Sat, 28 Jan 2023 21:08:24 +0000
Message-ID: <212407.rc1089813369@nixpkgs.nixlore.dev>
In-Reply-To: <212407.patch.ac47db290b06@nixpkgs.nixlore.dev>
References: <212407@nixpkgs.nixlore.dev> <212407.patch.ac47db290b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212407#discussion_r1089813369
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hledger-utils/default.nix b/pkgs/development/python-modules/hledger-utils/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  src = fetchPypi {
> +    # pname = "hledger_utils";
> +    inherit version pname;
> +    hash = "sha256-+v627zjwy5t5MUjQJioNkRLrcOgI9LxAdscvarOikHw=";
> +  };
> +
> +  format = "pyproject";

Please move format just below version.
