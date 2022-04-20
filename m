From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Wed, 20 Apr 2022 18:17:20 +0000
Message-ID: <165484.rc854425815@nixpkgs.nixlore.dev>
In-Reply-To: <165484.rc854373614@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.rc854373614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r854425815
X-GitHub-Login: AtilaSaraiva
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

It would be kind of a daunting task to grab every last error message but I guess I could add a comment saying that the tests are failing because of MPI issues, but they pass outside the nix-build.
