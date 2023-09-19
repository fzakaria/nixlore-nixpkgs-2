From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Tue, 19 Sep 2023 07:11:16 +0000
Message-ID: <249464.rc1329670921@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305968357@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305968357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1329670921
X-GitHub-Login: jfly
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

Marking this resolved. Please reopen if you think we should do something different.
