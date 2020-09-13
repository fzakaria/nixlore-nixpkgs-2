From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode/vscodium: split update scripts
Date: Sun, 13 Sep 2020 22:13:03 +0000
Message-ID: <97938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97938
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Recently the versions of vscode and vscodium have diverged (see https://github.com/VSCodium/vscodium/issues/501), meaning that the updates for one package fail while the other succeeds. This PR splits up the update scripts so that one can be run with out the other and vice-versa.

###### Things done
Tested that both scripts still function as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97938
base-commit: 10e2e5be3063a4264226da41d4d11ac1a7710500
