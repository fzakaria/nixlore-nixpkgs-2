From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Wed, 28 Jun 2023 06:54:10 +0000
Message-ID: <239969.rc1244768124@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1244725236@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1244725236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1244768124
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -17,46 +22,156 @@
> [...]
> +    ${python.pythonForBuild.interpreter} -m pip wheel \
> +      --verbose \
> +      --no-index \
> +      --no-deps \
> +      --no-clean \
> +      --no-build-isolation \
> +      --wheel-dir dist \
> +      --config-settings 'builddir=build' \

On a 2nd thought, I'll remove the commit that changes the buildPhase, and not mark this PR as a draft, so we could get going with the other changes that we agree on.
