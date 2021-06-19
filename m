From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.reason-native: refactor into individual packages
Date: Sat, 19 Jun 2021 18:53:04 +0000
Message-ID: <127488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127488
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Refactor away from NewScope to individual packages.
* Package `reason-native-qcheck-rely` renamed to `reason-native-rely-qcheck`.

Sorry about the rework. [Fixes overriding.](https://github.com/NixOS/nixpkgs/pull/125427#discussion_r652821826)
I've tried using these packages and was very annoying the extra scope. I guess it is for the better.

--

To build all packages, run:

> nix build .#ocamlPackages.reason-native-console .#ocamlPackages.reason-native-dir .#ocamlPackages.reason-native-file-context-printer .#ocamlPackages.reason-native-fp .#ocamlPackages.reason-native-pastel .#ocamlPackages.reason-native-pastel-console .#ocamlPackages.reason-native-rely-qcheck .#ocamlPackages.reason-native-refmterr .#ocamlPackages.reason-native-rely .#ocamlPackages.reason-native-rely-junit-reporter .#ocamlPackages.reason-native-console.passthru.tests.console

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127488
base-commit: 917be311c63107d5208c72e14c2da5ada48ae06b
