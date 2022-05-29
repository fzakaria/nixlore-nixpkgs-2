From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rpcbind service fails breaking some tests
Date: Sun, 29 May 2022 19:14:11 +0000
Message-ID: <175339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175339
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In NixOS VM tests, `rpcbind` service sometimes fails to start. This breaks e.g. GlusterFS tests.

### Steps To Reproduce
Steps to reproduce the behavior:

Building `nixosTests.glusterfs` — GlusterFS service fails due to dependency on RPC Bind service.

See also https://github.com/NixOS/nixpkgs/pull/174688

### Expected behavior

Some result related to GlusterFS.

### Notify maintainers

Have not yet had time to bisect and determine what's going on.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175339
