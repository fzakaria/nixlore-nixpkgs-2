From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.graphql-core: 3.1.7 -> 3.2.0
Date: Thu, 20 Jan 2022 22:55:30 +0000
Message-ID: <155748.c1017998722@nixpkgs.nixlore.dev>
In-Reply-To: <155748@nixpkgs.nixlore.dev>
References: <155748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155748#issuecomment-1017998722
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:
```
builder for '/nix/store/35843cyh5whq5zpq4bww4b5agbiy1c7w-python3.9-gql-3.0.0rc0.drv' failed with exit code 1; last 10 log lines:
  adding 'gql-3.0.0rc0.dist-info/top_level.txt'
  adding 'gql-3.0.0rc0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  Processing ./gql-3.0.0rc0-py2.py3-none-any.whl
  ERROR: Could not find a version that satisfies the requirement graphql-core<3.2,>=3.1.5 (from gql) (from versions: none)
  ERROR: No matching distribution found for graphql-core<3.2,>=3.1.5
```
```
builder for '/nix/store/bgplybj8yyw7889qbwv7ipgdndx09dyg-python3.9-graphql-relay-3.1.0.drv' failed with exit code 1; last 10 log lines:
  >       assert result == (expected, None)
  E       AssertionError: assert ExecutionResu...th=['node'])]) == ({'node': {'i...Wing'}}, None)
  E         Use -v to get the full diff

  tests/test_star_wars_object_identification.py:90: AssertionError
  =========================== short test summary info ============================
  FAILED tests/test_star_wars_object_identification.py::test_correctly_refetches_rebels
  FAILED tests/test_star_wars_object_identification.py::test_correctly_refetches_empire
  FAILED tests/test_star_wars_object_identification.py::test_correctly_refetches_xwing
  ========================= 3 failed, 4 passed in 0.43s ==========================
```
