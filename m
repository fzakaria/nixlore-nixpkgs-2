From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teams: fix wrapper workaround
Date: Tue, 10 May 2022 10:44:22 +0000
Message-ID: <172319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172319
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/170863#issuecomment-1122183874

We can't rely on the wrapper being a shell script, so we make our own wrapper to append the needed args.

Making a note here that it would be useful to have `--append-flags` in both implementations of `makeWrapper`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/172319
base-commit: 09675d874b0f3bd54ad06092b3c9409d0fa3d561
