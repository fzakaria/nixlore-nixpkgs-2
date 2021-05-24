From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] CODEOWNERS: merge the neovim lines as they are not additive
Date: Mon, 24 May 2021 14:48:55 +0000
Message-ID: <124266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124266
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

CODEOWNERS files always take that *last* match for a specific match.
Having two lines for the same path will only ever result in the last
line being used. The intention here was that both of these individuals
are owners of the neovim space and not just one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124266
base-commit: 27f8d4c36244968bd9565bcb663ff2307beab922
