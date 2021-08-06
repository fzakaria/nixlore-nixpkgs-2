From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.loca: init at 2.0.1
Date: Fri, 06 Aug 2021 09:04:31 +0000
Message-ID: <132863.rc684077197@nixpkgs.nixlore.dev>
In-Reply-To: <132863.rc684058562@nixpkgs.nixlore.dev>
References: <132863@nixpkgs.nixlore.dev> <132863.rc684058562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132863#discussion_r684077197
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loca/default.nix b/pkgs/development/python-modules/loca/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromSourcehut {
> +    owner = "~cnx";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1l6jimw3wd81nz1jrzsfw1zzsdm0jm998xlddcqaq0h38sx69w8g";
> +  };
> +
> +  doCheck = false;

[The only checks are static analyses](https://builds.sr.ht/~cnx/job/560833), i.e. linting, so I thought it would be redundant to rerun them.
