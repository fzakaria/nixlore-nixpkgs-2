From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] firefox: update
Date: Thu, 02 Jul 2020 13:11:59 +0000
Message-ID: <92043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92043
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upstream releases.

Contains #91746.

`firefox-esr-68` doesn't build. Looks like it's incompatible with the new `nss/nspr`.
The other 3 packages seem to build and work fine.

cc @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92043
base-commit: 5b2db9151c2acb4964726c9a40f33e6c39bbaed9
