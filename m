From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: fix build
Date: Sun, 15 Aug 2021 16:53:18 +0000
Message-ID: <134095.c899080835@nixpkgs.nixlore.dev>
In-Reply-To: <134095@nixpkgs.nixlore.dev>
References: <134095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134095#issuecomment-899080835
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134095` at 7bc602e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- aws-sam-cli

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'requests==2.23.0' doesn't match anything in file 'requirements/base.txt'
Near pkgs/development/tools/aws-sam-cli/default.nix:53:0:
```
   |
53 |     description = "CLI tool for local development and testing of Serverless applications";
   | ^
```
