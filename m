From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] partitionmanager: Wrap once
Date: Mon, 30 May 2022 01:34:58 +0000
Message-ID: <175380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175380
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge both the GNOME and manual runtime `PATH` fixups into the automatic
Qt hook to end up with one wrapper containing all deduplicated variables
rather than three doing duplicate work and messing up `argv[0]`.

@peterhoeg @oxalica

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175380
base-commit: 07fa14a33822c249a1cf8957abb3d01d0cde758e
