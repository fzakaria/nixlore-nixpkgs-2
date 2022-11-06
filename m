From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsStatic.doas: fix build
Date: Sun, 06 Nov 2022 15:13:23 +0000
Message-ID: <199859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199859
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 * Patch configure script to not die on unrecognized --disable-shared
 * Pass -laudit when building statically with PAM support. Upstream buiild
   system does not use pkg-config, unfortunately.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199859
base-commit: 10142d4878cf615c7387a80c8eda49f83d224316
