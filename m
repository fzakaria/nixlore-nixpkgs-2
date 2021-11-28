From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildBazelPackage: fix sandboxed builds on darwin
Date: Sun, 28 Nov 2021 03:17:09 +0000
Message-ID: <147649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147649
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - [ ] Upstream [claims](https://docs.bazel.build/versions/4.2.1/user-manual.html) that the `--batch` is less performant than the server/client mode. Would be nice to check if that applies to our case.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147649
base-commit: b7020a3db09ea4a070338e99fc6177a03c0c5cdd
