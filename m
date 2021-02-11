From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.nbxmpp: Fix dependency specs
Date: Thu, 11 Feb 2021 00:55:35 +0000
Message-ID: <112673.c777141539@nixpkgs.nixlore.dev>
In-Reply-To: <112673@nixpkgs.nixlore.dev>
References: <112673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112673#issuecomment-777141539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112673` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- python39Packages.nbxmpp: log was empty

3 packages built:

- gajim
- python37Packages.nbxmpp
- python38Packages.nbxmpp
```
    File "/build/precis_i18n-1.0.0/test/test_golden.py", line 44, in check_disallow                                                                                                               input_.encode(profile)                                                                                                                                                                  LookupError: unknown encoding: UsernameCaseMapped:ToLower                                                                                                                                                                                                                                                                                                                               ----------------------------------------------------------------------                                                                                                                      Ran 56 tests in 41.704s                                                                                                                                                                                                                                                                                                                                                                 FAILED (errors=1)                                                                                                                                                                           Test failed: <unittest.runner.TextTestResult run=56 errors=1 failures=0>                                                                                                                    error: Test failed: <unittest.runner.TextTestResult run=56 errors=1 failures=0>                                                                                                           cannot build derivation '/nix/store/rlvhb299nv29x4chm89dzq8f1f3jcnxj-python3.9-nbxmpp-1.0.2.drv': 1 dependencies couldn't be built                                                          cannot build derivation '/nix/store/v7zyldb900yzl61zzn59c88p55wirhml-env.drv': 1 dependencies couldn't be built 
	```
