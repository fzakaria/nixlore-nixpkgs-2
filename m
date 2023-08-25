From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 25 Aug 2023 17:47:49 +0000
Message-ID: <249464.rc1305968357@nixpkgs.nixlore.dev>
In-Reply-To: <249464.patch.82056f0fc364@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.patch.82056f0fc364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1305968357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybars3/default.nix b/pkgs/development/python-modules/pybars3/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = [
> +    pymeta3
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    ${python3.interpreter} tests.py
> +    runHook postCheck

Isn't this just running the unittests with the tests under tests/? Can't pytest run those?
