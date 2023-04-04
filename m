From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] WIP: python3Packages.load_libstdcxx: init at 0.0.1
Date: Tue, 04 Apr 2023 18:04:37 +0000
Message-ID: <224686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224686
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A helper for verifying that python packages built with a non-standard stdenv (e.g. cuda-enabled packages overriding the stdenv to satisfy nvcc) do not cause libstdc++ mismatch errors at runtime. Just append this module to `pythonImportsCheck`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224686
base-commit: a3cff1f0527ba7a5be7ac7a802002c3dab267a94
