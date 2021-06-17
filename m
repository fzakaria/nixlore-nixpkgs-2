From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: 2.4.1 -> 2.5.0
Date: Thu, 17 Jun 2021 01:23:43 +0000
Message-ID: <125328.r685789191@nixpkgs.nixlore.dev>
In-Reply-To: <125328@nixpkgs.nixlore.dev>
References: <125328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125328#pullrequestreview-685789191
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting failures with the workspace patch:
```
builder for '/nix/store/rnihdl75h1hjbsb5w5lndgqq2bd3hfv7-tensorflow-2.5.0-deps.tar.gz.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/dilp69q5sl8dp3ap9rdv846vswc9mfby-source
  source root is source
  patching sources
  applying patch /nix/store/n5axpn1z4vxs0k70rding3amddsgwmbr-relax-dependencies.patch
  patching file tensorflow/tools/pip_package/setup.py
  applying patch /nix/store/r8f344p126557b641i3l3krxwnffn5ss-workspace.patch
  patching file WORKSPACE
  Hunk #1 FAILED at 12.
  1 out of 1 hunk FAILED -- saving rejects to file WORKSPACE.rej
```
