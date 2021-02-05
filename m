From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] duf: 0.5.0 -> 0.6.0, other cleanups, add me as maintainer to some packages
Date: Fri, 05 Feb 2021 14:11:01 +0000
Message-ID: <112011.c774055696@nixpkgs.nixlore.dev>
In-Reply-To: <112011@nixpkgs.nixlore.dev>
References: <112011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112011#issuecomment-774055696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/ydy2awlgk4w4lg15y6fcwsmh2lkyh6cc-python3.8-slackclient-1.2.1.drv' failed with exit code 1; last 10 log lines:                                                         Check whether the following modules can be imported: slack                                                                                                                                  Traceback (most recent call last):                                                                                                                                                            File "<string>", line 1, in <module>                                                                                                                                                        File "<string>", line 1, in <lambda>                                                                                                                                                        File "/nix/store/wkw6fsjasr7jbbrlakxxpbiapa8hws42-python3-3.8.7/lib/python3.8/importlib/__init__.py", line 127, in import_module                                                              return _bootstrap._gcd_import(name[level:], package, level)                                                                                                                               File "<frozen importlib._bootstrap>", line 1014, in _gcd_import                                                                                                                             File "<frozen importlib._bootstrap>", line 991, in _find_and_load                                                                                                                           File "<frozen importlib._bootstrap>", line 973, in _find_and_load_unlocked                                                                                                                ModuleNotFoundError: No module named 'slack'                                                                                                                                              cannot build derivation '/nix/store/niqcq7bb5479c1djc5a2fvw76skcbvmy-errbot-6.1.1.drv': 1 dependencies couldn't be built                                                                    cannot build derivation '/nix/store/5v09380mrgxaymmnrmgplaasg1rwmq16-review-shell.drv': 1 dependencies couldn't be built                                                                    error: --- Error ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- nixbuild of '/nix/store/5v09380mrgxaymmnrmgplaasg1rwmq16-review-shell.drv' fail
```
