From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why is there random_1_2_0 in hackage-packages.nix?
Date: Sun, 28 Jun 2020 17:47:53 +0000
Message-ID: <91733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91733
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I want to use the latest version of random but it seems I have to use random_1_2_0. This causes nix to rebuild ghc.

**Expected behavior**
I'd like to be able to use the latest version of random without having to do anything special i.e. random should point at random-1.2 in hackage and ghc should not get rebuilt.

**Notify maintainers**

@peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91733
