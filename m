From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: import sympy 1.9 update patch
Date: Thu, 04 Nov 2021 19:03:58 +0000
Message-ID: <144648.c961334765@nixpkgs.nixlore.dev>
In-Reply-To: <144648@nixpkgs.nixlore.dev>
References: <144648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144648#issuecomment-961334765
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofBorg's `check-meta` seems broken on aarch64-linux:
```
while evaluating 'handleEvalIssue' at /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/pkgs/stdenv/generic/check-meta.nix:188:38, called from /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/pkgs/stdenv/generic/check-meta.nix:303:14:
Package ‘python3.9-debugpy-1.5.1’ in /var/lib/gc-of-borg/nix-test-rs-6/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-6/pkgs/development/python-modules/debugpy/default.nix:86 is not supported on ‘aarch64-linux’, refusing to evaluate.
```
This is unrelated to Sage.
