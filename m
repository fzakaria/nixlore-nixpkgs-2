From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nanoemoji: init at 0.15.1
Date: Mon, 17 Jul 2023 18:49:49 +0000
Message-ID: <243967.rc1265772846@nixpkgs.nixlore.dev>
In-Reply-To: <243967.rc1265657274@nixpkgs.nixlore.dev>
References: <243967@nixpkgs.nixlore.dev> <243967.rc1265657274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243967#discussion_r1265772846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ninja/default.nix b/pkgs/development/python-modules/ninja/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest
> +    pytest-cov
> +    pytest-runner
> +    pytest-virtualenv
> +    codecov
> +    coverage

Just remove the options from setup.cfg, we do that all the time
