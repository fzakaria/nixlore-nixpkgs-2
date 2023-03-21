From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matrix-synapse: fix signing key path in fix-permissions script
Date: Tue, 21 Mar 2023 11:22:33 +0000
Message-ID: <222336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222336
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preStart script will fail if the signing_key_path is nonstandard.

- [x] Built on x86_64-linux
- [x] Executed on an environment where `signing_key_path` is not default and verified the `ExecStartPre` script succeeds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222336
base-commit: 625cfdd6b5372558d20306b4fd23c10d42e47d9d
