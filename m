From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mk-python-derivation.nix: fix indentation
Date: Sat, 27 Jun 2020 14:38:23 +0000
Message-ID: <91667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91667
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I got confused while reading through `mk-python-derivation.nix`. I think the current indentation is misleading.
The indented opening brace in line 106 belongs to the closing brace in line 176 which had no indentation.
###### Things done
Fixed the indentation. (No functional change)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91667
base-commit: d651626eb9ed7a4913ac61147178d498d5867fe9
