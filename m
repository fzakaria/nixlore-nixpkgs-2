From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kubeone: fix version
Date: Sun, 04 Sep 2022 00:08:16 +0000
Message-ID: <189670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189670
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kubeone: fix version
* Add flags

Upstream is using: 
* "-extldflags=-zrelro"
* "-extldflags=-znow"

I'm not sure what it does.
@SuperSandro2000 Any idea?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189670
base-commit: a567e6bda5a221f42ac1740a444b46904a0ec17a
