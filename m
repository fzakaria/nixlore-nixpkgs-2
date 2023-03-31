From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycddl: init at 0.4.0
Date: Fri, 31 Mar 2023 09:31:20 +0000
Message-ID: <221220.rc1154251903@nixpkgs.nixlore.dev>
In-Reply-To: <221220.patch.9a8b829a8944@nixpkgs.nixlore.dev>
References: <221220@nixpkgs.nixlore.dev> <221220.patch.9a8b829a8944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221220#discussion_r1154251903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycddl/default.nix b/pkgs/development/python-modules/pycddl/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    # result of it being missing by removing it from the requirements list.
> +    sed -i -e /pytest-benchmark/d requirements-dev.txt
> +
> +    # Now that we've gotten rid of pytest-benchmark we need to get rid of the
> +    # benchmarks too, otherwise they fail at import time due to the missing
> +    # dependency.
> +    rm tests/test_benchmarks.py
> +    '';

```suggestion
  '';
```
