From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{muscima, mung, omrdatasettools}: init
Date: Fri, 23 Apr 2021 22:44:14 +0000
Message-ID: <120472.rc619529449@nixpkgs.nixlore.dev>
In-Reply-To: <120472.patch.ed68fa60fba4@nixpkgs.nixlore.dev>
References: <120472@nixpkgs.nixlore.dev> <120472.patch.ed68fa60fba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120472#discussion_r619529449
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mung/default.nix b/pkgs/development/python-modules/mung/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    url = "https://github.com/OMR-Research/mung.git";
> +    rev = "8fc816177e15889bd397eb20725441dbe21b8620";
> +    sha256 = "1sann02126aas61f67kn4038raaj9arwq302nmi6vihsawy40sm5";
> +  };
> +#   src = fetchPypi {
> +#     inherit pname version;
> +#     sha256 = "17mjkiizfz3441h3xksw4bdaxv9962qsbdqip3vw39jglm78cpv1";
> +#   };

Please remove dead code.
