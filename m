From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.black: Move optional deps to passthru
Date: Fri, 23 Sep 2022 09:30:46 +0000
Message-ID: <192462.c1255990402@nixpkgs.nixlore.dev>
In-Reply-To: <192462@nixpkgs.nixlore.dev>
References: <192462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192462#issuecomment-1255990402
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 192462` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- cwltool
- python310Packages.schema-salad
- spyder (python310Packages.spyder)
- python39Packages.schema-salad
- python39Packages.spyder

  15 packages built:

- black (python310Packages.black)
- black-macchiato (python310Packages.black-macchiato)
- python310Packages.betterproto
- python310Packages.mypy-boto3-builder
- python310Packages.ptpython
- python310Packages.pytest-black
- python310Packages.python-lsp-black
- python39Packages.betterproto
- python39Packages.black
- python39Packages.black-macchiato
- python39Packages.ptpython
- python39Packages.pytest-black
- python39Packages.python-lsp-black
- tests.testers.nixosTest-example
- tests.trivial-builders.references
