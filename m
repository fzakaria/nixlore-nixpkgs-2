From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dumb-init: fix musl
Date: Fri, 16 Dec 2022 17:38:42 +0000
Message-ID: <206434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206434
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dumb-init: fix musl

Tested in `linux-x86_64` as: `nix build .#pkgsMusl.dumb-init`

Without this patch master fails as:
![image](https://user-images.githubusercontent.com/5861043/208156742-078a9f3d-064f-475d-9de1-946d622e4109.png)

Musl is supported: https://github.com/Yelp/dumb-init#building-with-musl

---
This PR is ready for review. Feel free to review it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206434
base-commit: bf4294b338a33ee6bdd3115601539a63f62372a9
