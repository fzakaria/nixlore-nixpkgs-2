From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.requests-aws4auth: 0.9 -> 1.0
Date: Tue, 07 Jul 2020 03:06:14 +0000
Message-ID: <92488.r443531251@nixpkgs.nixlore.dev>
In-Reply-To: <92488@nixpkgs.nixlore.dev>
References: <92488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92488#pullrequestreview-443531251
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

some regressions:
```
error: build of '/nix/store/dhx9ks1kr7sx7n65pn54pk8qw70ss0md-python3.7-requests-aws4auth-1.0.drv' on 'ssh://build' failed: builder for '/nix/store/dhx9ks1kr7sx7n65pn54pk8qw70ss0md-python3.7-requests-aws4auth-1.0.drv' failed with exit code 2
builder for '/nix/store/dhx9ks1kr7sx7n65pn54pk8qw70ss0md-python3.7-requests-aws4auth-1.0.drv' failed with exit code 1; last 10 log lines:
  Sourcing python-imports-check-hook.sh
  Using pythonImportsCheckPhase
  Sourcing python-namespaces-hook
  unpacking sources
  unpacking source archive /nix/store/z0a9kwvxrl4r7r12ciag0na68p4whv3h-requests-aws4auth-1.0.tar.gz
  source root is requests-aws4auth-1.0
  setting SOURCE_DATE_EPOCH to timestamp 1591475535 of file requests-aws4auth-1.0/setup.cfg
  patching sources
  sed: can't read requests_aws4auth/service_parameters.py: No such file or directory
  builder for '/nix/store/dhx9ks1kr7sx7n65pn54pk8qw70ss0md-python3.7-requests-aws4auth-1.0.drv' failed with exit code 2
error: build of '/nix/store/nnbp4nf083rwz95w9h64ik2gips2hb38-python3.8-requests-aws4auth-1.0.drv' on 'ssh://build' failed: builder for '/nix/store/nnbp4nf083rwz95w9h64ik2gips2hb38-python3.8-requests-aws4auth-1.0.drv' failed with exit code 2
builder for '/nix/store/nnbp4nf083rwz95w9h64ik2gips2hb38-python3.8-requests-aws4auth-1.0.drv' failed with exit code 1; last 10 log lines:
  Sourcing python-imports-check-hook.sh
  Using pythonImportsCheckPhase
  Sourcing python-namespaces-hook
  unpacking sources
  unpacking source archive /nix/store/z0a9kwvxrl4r7r12ciag0na68p4whv3h-requests-aws4auth-1.0.tar.gz
  source root is requests-aws4auth-1.0
  setting SOURCE_DATE_EPOCH to timestamp 1591475535 of file requests-aws4auth-1.0/setup.cfg
  patching sources
  sed: can't read requests_aws4auth/service_parameters.py: No such file or directory
  builder for '/nix/store/nnbp4nf083rwz95w9h64ik2gips2hb38-python3.8-requests-aws4auth-1.0.drv' failed with exit code 2
cannot build derivation '/nix/store/k0ivs468a28ll6smyvc1dg274sz9b45m-elasticsearch-curator-5.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8aaq4pj3r5rr8jm4xymsbqx2ihjdv415-env.drv': 3 dependencies couldn't be built
[2 built (2 failed), 6 copied (3.8 MiB), 0.4 MiB DL]
error: build of '/nix/store/8aaq4pj3r5rr8jm4xymsbqx2ihjdv415-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/92488
3 packages failed to build:
elasticsearch-curator python37Packages.requests-aws4auth python38Packages.requests-aws4auth

1 package built:
python27Packages.requests-aws4auth
```
