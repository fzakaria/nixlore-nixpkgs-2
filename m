From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lark-parser: 0.11.2 -> 0.11.3, python3Packages.cassandra-driver: 3.24.0 -> 3.25.0, pythonPackages.gremlinpython: unbreak
Date: Sun, 09 May 2021 15:29:17 +0000
Message-ID: <121719.c835828879@nixpkgs.nixlore.dev>
In-Reply-To: <121719@nixpkgs.nixlore.dev>
References: <121719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121719#issuecomment-835828879
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I got on darwin:

Result of `nixpkgs-review pr 121719` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.hypothesmith

  2 packages failed to build:

- python38Packages.cassandra-driver
- python39Packages.cassandra-driver

  8 packages built:

- python38Packages.gremlinpython
- python38Packages.hypothesmith
- python38Packages.lark-parser
- python38Packages.radish-bdd
- python39Packages.gremlinpython
- python39Packages.lark-parser
- python39Packages.radish-bdd
- terraform-compliance
