From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: Add libtasn1 to nativeBuildInputs
Date: Mon, 31 Aug 2020 20:08:56 +0000
Message-ID: <96868.c684010492@nixpkgs.nixlore.dev>
In-Reply-To: <96868@nixpkgs.nixlore.dev>
References: <96868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96868#issuecomment-684010492
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind rebasing on top of the latest master? You checked out a commit in the 10mins in which I accidentally broke it :(

specifically:
```
error: while querying the derivation named 'check-esxi-hardware-20181001':
while evaluating the attribute 'out.outPath' at /home/jon/.cache/nixpkgs-review/pr-96868/nixpkgs/lib/customisation.nix:156:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'check-esxi-hardware-20181001' at /home/jon/.cache/nixpkgs-review/pr-96868/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:108:5:
while evaluating 'getOutput' at /home/jon/.cache/nixpkgs-review/pr-96868/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /home/jon/.cache/nixpkgs-review/pr-96868/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:157:17, called from undefined position:
undefined variable 'pywbem' at /home/jon/.cache/nixpkgs-review/pr-96868/nixpkgs/pkgs/servers/monitoring/plugins/esxi.nix:30:51
```
