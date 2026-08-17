From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pyinfra: 3.9.2 -> 3.11.3, add pyinfra-testing
Date: Mon, 17 Aug 2026 09:00:25 +0000
Message-ID: <549338.rc3795039729@nixpkgs.nixlore.dev>
In-Reply-To: <549338.rc3722419243@nixpkgs.nixlore.dev>
References: <549338@nixpkgs.nixlore.dev> <549338.rc3722419243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338#discussion_r3795039729
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260817090025.Cu_j7AVfLTmDAg3Al4D4VKboz42rtWXHaehpQsrDmt4@z>

> diff --git a/pkgs/development/python-modules/pyinfra-testing/default.nix b/pkgs/development/python-modules/pyinfra-testing/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  # upstream ships no tests in the sdist; its test suite would also need pyinfra itself
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Generate unittest tests for pyinfra facts and operations from data files";
> +    homepage = "https://github.com/pyinfra-dev/pyinfra-testing";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.dotlambda ];

Seems like the wrong maintainer sneaked in here one more time 😇
