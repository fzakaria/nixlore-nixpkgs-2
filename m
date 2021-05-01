From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bring the Haskell documentation back into nixpkgs
Date: Sat, 01 May 2021 15:45:06 +0000
Message-ID: <121403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121403
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Suggestion**

This is a suggestion to move the documentation for haskellPackages back into the nixpkgs manual. It is currently maintained in the cabal2nix repo and hosted at https://haskell4nix.readthedocs.io

Pros:
* Unified design and single entry point for users
* Easier to edit and discover
* Documentation and changes to nixpkgs can be done in the same commit/PR.
* No one needs to maintain the extra page.

Cons:
* (Small) parts of it need to be translated to md.
* Right now the nixpkgs manual has a much worse table of content and we don‘t get anchor-links for 4th level headings.

Alternatives:
* Never do this
* Do this only when the nixpkgs manual has been switched to mdbook, which is apparently going to happen.

I am mentioning this because I‘d like our new workflows and scripts to be documented asap.

What do you think @NixOS/haskell?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121403
