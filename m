From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos options markdown: fix html escaping
Date: Sat, 05 Nov 2022 21:20:24 +0000
Message-ID: <199770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199770
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

\<foo\> will often be displayed like \<foo>, for example by mkdocs.

I've tested a number of markdown renderers and they render html escape sequences fine.

cc @pennae

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199770
base-commit: 3b21dadc8e4d4e6629581caf345721d5ea988e16
