From: "kreativmonkey" <kreativmonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.05] nixos/bookstack: fix error message output
Date: Sun, 24 Oct 2021 08:46:08 +0000
Message-ID: <142722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142722
X-GitHub-Login: kreativmonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There was a wrong massage output for errors on setup "mediawiki" instead of "bookstack" thats a bit confusing.

###### Things done

I only change the output massage and nothing else so the package will work like before! No new tests are needed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142722
base-commit: 95eed9b64eee24975b880308065654fd059f22c3
