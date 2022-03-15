From: "hexagonrecursion" <hexagonrecursion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] documentation: fix the nix-env metadata query example
Date: Tue, 15 Mar 2022 08:20:24 +0000
Message-ID: <164228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164228
X-GitHub-Login: hexagonrecursion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Updated the metadata query example because `nix-env -qa hello --json` did not print the metadata. I had to add the `--meta` flag

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164228
base-commit: aa6313a23d749f0d73f91af35a2fe15e74501451
