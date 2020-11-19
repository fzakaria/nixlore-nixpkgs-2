From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.dulwich: Tests segfault on master
Date: Thu, 19 Nov 2020 13:48:48 +0000
Message-ID: <104275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104275
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

From https://hydra.nixos.org/build/130281889:

```
test_three_way_merge_lca (dulwich.tests.test_graph.FindMergeBaseTests) ... ok
test_finder (dulwich.tests.test_greenthreads.TestGreenThreadsMissingObjectFinder) ... /nix/store/bpjmywpnw8bvwlbmzbg6gyvj2a2k1b3l-setuptools-check-hook/nix-support/setup-hook: line 4:   297 Segmentation fault      (core dumped) /nix/store/18656kvqazm74bj7k3mdkwmdlqfyf581-python3-3.8.6/bin/python3.8 nix_run_setup test
builder for '/nix/store/yhzwwhbcfw8vrm1cnqgsfa3xv1hh0s4p-python3.8-dulwich-0.20.11.drv' failed with exit code 139
```

This currently breaks at least mercurial and haskell-language-server.

**Notify maintainers**

@k0ral @FRidh @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104275
