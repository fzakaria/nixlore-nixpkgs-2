From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/flatpak: Remove `guiPackages` internal option
Date: Tue, 18 May 2021 12:04:54 +0000
Message-ID: <123507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123507
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It was basically just a `environment.systemPackages` synonym, only GNOME used it, and it was stretching the responsibilities of the flatpak module too far.

It also makes it cleaner to avoid installing the program using GNOME module’s `excludePackages` option.

Partially reverts: https://github.com/NixOS/nixpkgs/pull/101516
Fixes: https://github.com/NixOS/nixpkgs/issues/110310

###### Things done

GNOME VM still evaluates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123507
base-commit: 9f67421fe819aac118dcf5d9176e99abc12c4101
