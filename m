From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimUtils.packdir: only include python3 if needed
Date: Fri, 02 Dec 2022 15:24:15 +0000
Message-ID: <204128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204128
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeCustomizable` can be called on vim derivations that don't depend on python, so avoid including python3 in the environment if there are no python3 dependencies.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/204128
base-commit: 260de5901e5bb56563528794bda6ff10ddddb80a
