From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bionic-prebuild: Export static libc, libm, libdl as well
Date: Wed, 05 Jan 2022 06:55:56 +0000
Message-ID: <153571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153571
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building static android (linux-bionic) binaries requires us to have access to static versions of libc, libm, libdl, ... Export those as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153571
base-commit: fc06653254a1d8e3840fff5f3ad23a9adf8fc3c8
