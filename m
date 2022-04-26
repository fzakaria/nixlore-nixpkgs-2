From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 00:15:59 +0000
Message-ID: <170346.rc858118671@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r858118671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/fix-python-deps.sh b/pkgs/development/interpreters/python/hooks/fix-python-deps.sh
> @@ -0,0 +1,76 @@
> [...]
> +#   { …, pythonPackages, … }:
> +#
> +#   pythonPackages.buildPythonPackage {
> +#     …
> +#     nativeBuildInputs = [ pythonPackages.fixPythonDepsHook ];
> +#
> +#     # Already the default, only change if necessary
> +#     requirementsTxt = "requirements.txt";

I don't think this currently would fail if I provided a none existing file here.
