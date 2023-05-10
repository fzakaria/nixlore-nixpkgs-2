From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cbqn: updates and a bugfix
Date: Wed, 10 May 2023 18:56:18 +0000
Message-ID: <231146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231146
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update `replxx` and `singeli` submodules to the version that the CBQN repository tag `v0.2.0` has. It is the version currently packaged in nixpkgs.
- Update `mbqn` to the latest version. `mbqn` is used to generate the bytecode in the derivations that do not have `-standalone`.
- Fix a bug where both `cbqn` and `cbqn-replxx` had replxx enabled if `enableSingeli` was true.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231146
base-commit: 8391403bf2cb6c930125643e92abe50c9c008044
