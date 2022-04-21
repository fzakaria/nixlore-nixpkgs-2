From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Thu, 21 Apr 2022 00:22:48 +0000
Message-ID: <165484.rc854668536@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc854373614@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc854373614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r854668536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  disabledTestPaths = [
> +    "tests/test_pickle.py"
> +    "tests/test_benchmark.py"
> +    "tests/test_mpi.py"
> +    "tests/test_autotuner.py"
> +    "tests/test_data.py"
> +    "tests/test_dse.py"
> +    "tests/test_gradient.py"

yeah, that would already be better than nothing to have some indication whats going on.
