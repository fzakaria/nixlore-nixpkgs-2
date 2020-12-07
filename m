From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.MojoUserAgentCached: init at 1.12
Date: Mon, 07 Dec 2020 15:58:05 +0000
Message-ID: <106255.c740008151@nixpkgs.nixlore.dev>
In-Reply-To: <106255@nixpkgs.nixlore.dev>
References: <106255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106255#issuecomment-740008151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106255` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- perl530Packages.MojoUserAgentCached
- perl532Packages.MojoUserAgentCached

  2 packages built:

- perl530Packages.AlgorithmLCSS
- perl532Packages.AlgorithmLCSS
```
builder for '/nix/store/9q2vjvp2y3qbsdpy302imswhp1r5cjx0-perl5.30.3-Mojolicious-8.67.drv' failed with exit code 2; last 10 log lines:                                                         t/mojolicious/yaml_config_lite_app.t     (Wstat: 256 Tests: 3 Failed: 0)                                                                                                                      Non-zero exit status: 1                                                                                                                                                                     Parse errors: No plan found in TAP output                                                                                                                                                 t/test/mojo.t                            (Wstat: 65280 Tests: 1 Failed: 0)                                                                                                                    Non-zero exit status: 255                                                                                                                                                                   Parse errors: No plan found in TAP output                                                                                                                                                 Files=104, Tests=3173, 52 wallclock secs ( 1.05 usr  0.41 sys + 38.22 cusr  8.80 csys = 48.48 CPU)                                                                                          Result: FAIL                                                                                                                                                                                Failed 40/104 test programs. 4/3173 subtests failed.                                                                                                                                        make: *** [Makefile:1424: test_dynamic] Error 255                                                                                                                                         cannot build derivation '/nix/store/mizvdyiibarmfhnrygg341cqgyvff26h-perl5.30.3-Mojo-UserAgent-Cached-1.12.drv': 1 dependencies couldn't be built                                           builder for '/nix/store/5zs649ysb781zvmcl166qhris2amnfkn-perl5.32.0-Mojolicious-8.67.drv' failed with exit code 2; last 10 log lines:                                                         t/mojolicious/yaml_config_lite_app.t     (Wstat: 256 Tests: 3 Failed: 0)                                                                                                                      Non-zero exit status: 1                                                                                                                                                                     Parse errors: No plan found in TAP output                                                                                                                                                 t/test/mojo.t                            (Wstat: 65280 Tests: 1 Failed: 0)                                                                                                                    Non-zero exit status: 255                                                                                                                                                                   Parse errors: No plan found in TAP output
  Files=104, Tests=3173, 53 wallclock secs ( 1.04 usr  0.41 sys + 38.83 cusr  8.74 csys = 49.02 CPU)
  Result: FAIL
  Failed 40/104 test programs. 4/3173 subtests failed.
  make: *** [Makefile:1426: test_dynamic] Error 255
cannot build derivation '/nix/store/3c233w8faiji21wyaw8jx4k4cy9nwcjh-perl5.32.0-Mojo-UserAgent-Cached-1.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0avk5pdm7gbg6qkcdz6qpjn8xlbrz8nd-env.drv': 2 dependencies couldn't be built
```
