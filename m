From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 22:17:22 +0000
Message-ID: <170346.rc859190305@nixpkgs.nixlore.dev>
In-Reply-To: <170346.rc858116097@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.rc858116097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r859190305
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/fix-python-deps.sh b/pkgs/development/interpreters/python/hooks/fix-python-deps.sh
> @@ -0,0 +1,76 @@
> [...]
> +# or all '*.desktop' files placed inside the 'share/applications'
> +# folder of each `desktopItems` argument.
> +
> +declare -a relaxPythonDeps
> +declare -a unlockPythonDeps
> +declare -a removePythonDeps
> +
> +requirementsTxt="${requirementsTxt:-requirements.txt}"

Still thinking if it would be a good idea to also accept a vector for example, so we could have multiple files being passed.

But maybe that is too much.
