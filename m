From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove `ardour_6` package once ardour 7 is stable
Date: Thu, 20 Oct 2022 00:18:13 +0000
Message-ID: <196841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196841
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/pull/196290 is adding ardour 7.0 to the repository. As noted by @magnetophon, 7.0 still experiences crashes. Thus we've opted to keep version 6.9 around for a little while for people to optionally use as a more stable base for their projects.

Once ardour 7.x (package name `ardour`) is deemed stable, ardour 6.x (package name `ardour_6`) should be removed from nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196841
