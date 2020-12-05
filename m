From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS Plasma test should check that KDED is running
Date: Sat, 05 Dec 2020 03:03:57 +0000
Message-ID: <105944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105944
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test for Plasma should check that KDED is running. We have had problems in the past with KDED silently crashing. This affects the availability of important services like global shortcut keys.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105944
