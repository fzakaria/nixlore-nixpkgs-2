From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: fix packages that use poetry as build backend to use poetry-core
Date: Tue, 10 Nov 2020 16:50:39 +0000
Message-ID: <103325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103325
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The build backend for Poetry was split out into a separate package, `poetry-core`. Unfortunately, most packages requiring it, still refer to `poetry.masonry.api` instead of the preferred `poetry.core.masonry.api`.

Note these are upstream bugs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103325
