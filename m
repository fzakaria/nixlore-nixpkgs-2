From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] python3Packages.pipdeptree: 4.2.18 -> 4.2.20
Date: Sun, 13 Dec 2026 01:11:14 +0000
Message-ID: <601617.c7663407441@nixpkgs.nixlore.dev>
In-Reply-To: <601617@nixpkgs.nixlore.dev>
References: <601617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601617#issuecomment-7663407441
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 601617 --tests`
Commit: `a915e94176040c31794d6bcebed36a3cc290cbff`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python314Packages.pipdeptree
- python313Packages.pipdeptree

---
### `aarch64-linux`

  ✅ 2 packages built:

- python314Packages.pipdeptree
- python313Packages.pipdeptree

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python314Packages.pipdeptree

  ✅ 1 package built:

- python313Packages.pipdeptree

---

python314Packages.pipdeptree
<pre>tests/test_api.py ...................................................... [ 25%]
..............                                                           [ 30%]
tests/test_build_limited_api.py .....                                    [ 32%]
tests/test_build_version.py ..........................................   [ 49%]
tests/test_cli.py ...................................................... [ 70%]
............s.....................                                       [ 83%]
tests/test_docs.py .......                                               [ 85%]
tests/test_egg_link_memory.py s                                          [ 86%]
tests/test_extras_memory.py ss                                           [ 87%]
tests/test_interpreter_query.py ............                             [ 91%]
tests/test_lock_memory.py s                                              [ 92%]
tests/tools/test_check_release_wheels.py .............                   [ 97%]
tests/tools/test_release.py .......                                      [100%]

======================== 252 passed, 5 skipped in 9.84s ========================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestcachePhase&quot;}
Running phase: pytestRemoveBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pytestRemoveBytecodePhase&quot;}</pre>
