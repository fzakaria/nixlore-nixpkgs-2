From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "garage: 0.8.2 -> 0.8.3"
Date: Tue, 05 Sep 2023 21:44:02 +0000
Message-ID: <253522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253522
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#252142

While upgrading my NixOS hosts, I ran into an issue where hosts running the new garage 0.8.3 are not able to talk to hosts still running 0.8.2. After talking to the upstream developers, we have figured out that this is a bug, and 0.8.3 will be yanked and a new 0.8.4 released with some changes that broke RPC protocol compatibility reverted.
See the matrix channel for more info: https://matrix.to/#/#garage:deuxfleurs.fr

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253522
base-commit: 6c494b786471f176b4327682170dcc454c49f1b6
