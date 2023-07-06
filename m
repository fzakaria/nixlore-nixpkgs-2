From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc syntax section into chapter, link from nixos manual
Date: Thu, 06 Jul 2023 09:34:31 +0000
Message-ID: <241871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241871
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We noticed that the NixOS manual doesn't explain its syntax.
Well, that syntax is from the nixpkgs manual.

Moved
```
Nixpkgs Manual / Contributing to Nixpkgs / Contributing to this documentation / Syntax
```
To
```
Nixpkgs Manual / Contributing to Nixpkgs / Nix documentation syntax
```
And provided a link to this new chapter under
```
NixOS Manual / Contributing to this manual
```
No further changes.

The id/anchor-link of the moved section-to-chapter is preserved, even though is starts with `sec-`, which is now less appropriate than `chap-`.

tag:alejandrosamemightyiam

Co-authored-by: Shahar "Dawn" Or <mightyiampresence@gmail.com>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/241871
base-commit: 34b3a809efcd30bf1508cd246af4e9d0c6357259
