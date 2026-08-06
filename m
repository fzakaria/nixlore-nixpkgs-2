From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyinfra: 3.9.2 -> 3.10.0, add pyinfra-testing
Date: Thu, 06 Aug 2026 05:05:01 +0000
Message-ID: <549338.rc3726029401@nixpkgs.nixlore.dev>
In-Reply-To: <549338.rc3722419243@nixpkgs.nixlore.dev>
References: <549338@nixpkgs.nixlore.dev> <549338.rc3722419243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338#discussion_r3726029401
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260806050501.NxOsD-IeBJ5z_Kmb7m0EpvZo0bi-OFZhYMk5G2dImkA@z>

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

Hi @nankeen and welcome! 🤗 
Have stumbled across https://github.com/NixOS/nixpkgs/tree/master/maintainers#how-to-become-a-maintainer already? If you're fine with it, please add yourself. If not, I'll step in as a maintainer for this package.
