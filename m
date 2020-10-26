From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fix cinnamon.cjs build
Date: Mon, 26 Oct 2020 14:40:32 +0000
Message-ID: <101767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101767
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gjs-1.66.0` of `leigh123linux/cjs` repo is a branch, not a tag, and there were a few commits to that branch since then. At the moment fresh fetching of `cjs` source is broken because of wrong `sha256`: it should be now `00a7zq5vvz65n18apdzqaai4pjzv26zybkxdspy17xcdyl9rk497`. `rev` should probably be pointed to a specific commit, not a branch?

_Originally posted by @quyse in https://github.com/NixOS/nixpkgs/pull/99008#issuecomment-716461920_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101767
