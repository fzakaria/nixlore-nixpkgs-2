From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonRelaxDepsHook: init
Date: Fri, 29 Apr 2022 08:39:00 +0000
Message-ID: <170813.rc861581586@nixpkgs.nixlore.dev>
In-Reply-To: <170813.rc861492064@nixpkgs.nixlore.dev>
References: <170813@nixpkgs.nixlore.dev> <170813.rc861492064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170813#discussion_r861581586
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/wheel-deps-versions-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-deps-versions-hook.sh
> @@ -0,0 +1,82 @@
> [...]
> +#
> +#   pythonPackages.buildPythonPackage {
> +#     …
> +#     nativeBuildInputs = [ pythonPackages.wheelDepsVersionsHook ];
> +#
> +#     # This will relax the dependency restrictions
> +#     # e.g.: abc>1,<=2 -> abc
> +#     relaxPythonDeps = [ "abc" ];

Makes sense for consistency. If I don't change this hook to `pythonSomethingSomethingHook` like suggested in the other comment I will make this change 👍 .
