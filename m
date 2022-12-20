From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] or-tools: add darwin support
Date: Tue, 20 Dec 2022 15:38:11 +0000
Message-ID: <201136.r1224702795@nixpkgs.nixlore.dev>
In-Reply-To: <201136@nixpkgs.nixlore.dev>
References: <201136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201136#pullrequestreview-1224702795
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 201136` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- or-tools
- python310Packages.ortools
- python39Packages.ortools
```
 96/394 Test #104: python_model_builder_assignment_mb .........................................***Failed    0.17 sec
Traceback (most recent call last):
  File "/tmp/nix-build-or-tools-9.4.drv-0/source/ortools/model_builder/samples/assignment_mb.py", line 17, in <module>
    from ortools.model_builder.python import model_builder
ModuleNotFoundError: No module named 'ortools.model_builder'
```
