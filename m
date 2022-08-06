From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vsketch: init at 1.0.0-alpha.0
Date: Sat, 06 Aug 2022 00:43:03 +0000
Message-ID: <178901.rc939458410@nixpkgs.nixlore.dev>
In-Reply-To: <178901.patch.db94e0751dc8@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev> <178901.patch.db94e0751dc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901#discussion_r939458410
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgelements/default.nix b/pkgs/development/python-modules/svgelements/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, pytest
> +, numpy
> +, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  version = "1.6.12"; # not quite!

Generally, when not using the upstream release we tag it `unstable-YEAR-MONTH-DAY`. This however is not a established convention. Some use `VERSION-REF`, which in this case is `1.6.12-761bb3`.
Please also leave a comment as to why you use a unstable version.
