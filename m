From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] makeWrapper to nativeBuildInputs
Date: Mon, 04 Apr 2022 19:41:01 +0000
Message-ID: <167225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167225
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Move makeWrapper to nativeBuildInputs for a couple of packages.

Note that this doesn't fix cross-compilation for most of these packages, it just prevents an (unclear) eval failure. It's also generally more correct.

###### Things done

- [x] Verify eval failure doesn't happen anymore due to makeWrapper in wrong input list

For some packages an eval failure still happens, this seems to be related with something regarding qt5 wrapping. Still need to figure that out :).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/167225
base-commit: 924d6ff34dfd6628989df44e5160b7784dbb07e6
