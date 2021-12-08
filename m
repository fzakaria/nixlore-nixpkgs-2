From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Wed, 08 Dec 2021 22:09:29 +0000
Message-ID: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #148547 

###### Things done

Reimplemented autoPatchelfHook in python for readability, proper cache dicts and speed!

/cc @aszlig sorry for pinging twice in a row. I would really appreciate your feedback on the implementation. For now it resides in a separate hook for ease of testing. It should replace the old one before merge.

In particular, the logic is now more clear, but maybe not the right one. And addAutoPatchelfSearchPath semantincs is broken, but works with all nixpkgs examples.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/149731
base-commit: cf9f1108594d61308f5552d9037d272e0d50513b
