From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: updateScript: Default to keep-going true when using commit feature
Date: Sat, 03 Oct 2020 08:41:54 +0000
Message-ID: <99450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99450
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When you're using the commit feature having the entire process stop because one update failed doesn't seem right.
I'd much rather skip failed updates and discard them, but keep going with successful ones committed. After the process exits I can figure out why a particular updateScript failed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99450
