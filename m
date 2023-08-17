From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aws-lambda-builders: 1.37.0 -> 1.39.0
Date: Thu, 17 Aug 2023 19:13:02 +0000
Message-ID: <244401.c1682823803@nixpkgs.nixlore.dev>
In-Reply-To: <244401@nixpkgs.nixlore.dev>
References: <244401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244401#issuecomment-1682823803
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will break the build of the aws-sam-cli package, because aws-lambda-builders dependency is missing in the pythonRelaxDeps list.

Added in pythonRelaxDeps with this PR: https://github.com/NixOS/nixpkgs/pull/249774

---

Result of `nixpkgs-review pr 244401` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist
- python310Packages.dsnap
- python310Packages.dsnap.dist
- python311Packages.dsnap
- python311Packages.dsnap.dist

  4 packages built:

- python310Packages.aws-lambda-builders
- python310Packages.aws-lambda-builders.dist
- python311Packages.aws-lambda-builders
- python311Packages.aws-lambda-builders.dist
