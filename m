From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Tue, 01 Dec 2020 09:08:07 +0000
Message-ID: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Replacing `wpa_supplicant` by `iwd` in the minimal iso image would slightly reduce size (assuming that something like https://github.com/NixOS/nixpkgs/pull/105559 get merged), while improving general user experience while installing.
Generally `iwd` is in many (all?) ways superior to the old wpa_supplicant based infrastructure these days..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105560
