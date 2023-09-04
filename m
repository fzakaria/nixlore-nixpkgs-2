From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khard: add manpages to output
Date: Mon, 04 Sep 2023 21:48:14 +0000
Message-ID: <252562.c1705721256@nixpkgs.nixlore.dev>
In-Reply-To: <252562@nixpkgs.nixlore.dev>
References: <252562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252562#issuecomment-1705721256
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failed, and was failing before the changes in this PR. Running `--version` outside of the build works.
```
$ nix build ".#khard.tests.version"
this derivation will be built:
  /nix/store/lbr4272p445qgwj0wfj9fg4b2c8z7hgv-khard-0.18.0-test-version.drv
building '/nix/store/lbr4272p445qgwj0wfj9fg4b2c8z7hgv-khard-0.18.0-test-version.drv'...
khard> khard --version returned a non-zero exit code.
khard> Traceback (most recent call last):
khard>   File "/nix/store/41dlvk08vb6vljn9s82hsykp30xs9ywp-khard-0.18.0/bin/.khard-wrapped", line 6, in <module>
khard>     from khard.khard import main
khard>   File "/nix/store/41dlvk08vb6vljn9s82hsykp30xs9ywp-khard-0.18.0/lib/python3.10/site-packages/khard/khard.py", line 17, in <module>
khard>     from . import helpers
khard>   File "/nix/store/41dlvk08vb6vljn9s82hsykp30xs9ywp-khard-0.18.0/lib/python3.10/site-packages/khard/helpers/__init__.py", line 9, in <module>
khard>     from ruamel.yaml.scalarstring import LiteralScalarString
khard> ModuleNotFoundError: No module named 'ruamel.yaml'
```
