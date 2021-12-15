From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.11] Remove myself from maintainers
Date: Wed, 15 Dec 2021 22:03:28 +0000
Message-ID: <150900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150900
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too much noise.

Done with `sed -i -E '/^\s+jtojnar\s*$/d;s/ @?jtojnar//g' $(rg ' @?jtojnar|^\s+jtojnar\s*$' -l -g '!maintainers/maintainer-list.nix')`.
(Always check the `rg` result beforehand to avoid corruption.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150900
base-commit: 982457a29a0ba35d0a6d3647c0f53ce130a12866
