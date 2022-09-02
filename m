From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.black: 22.6.0 -> 22.8.0
Date: Fri, 02 Sep 2022 12:42:27 +0000
Message-ID: <189433.c1235457655@nixpkgs.nixlore.dev>
In-Reply-To: <189433@nixpkgs.nixlore.dev>
References: <189433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189433#issuecomment-1235457655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/189433

5 packages failed to build:
cwltool python310Packages.schema-salad spyder python39Packages.schema-salad python39Packages.spyder

22 packages built:
black black-macchiato deltachat-desktop noto-fonts-emoji python310Packages.betterproto python310Packages.graphql-server-core python310Packages.mypy-boto3-builder python310Packages.nototools python310Packages.ptpython python310Packages.pytest-black python310Packages.python-lsp-black python39Packages.betterproto python39Packages.black python39Packages.black-macchiato python39Packages.graphql-server-core python39Packages.nototools python39Packages.ptpython python39Packages.pytest-black python39Packages.python-lsp-black tests.testers.nixosTest-example tests.trivial-builders.references twitter-color-emoji

All build failures are because of ``ERROR: No matching distribution found for mistune<0.9,>=0.8.1``.
