From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc-arm-embedded: meta.sourceProvenance = binaryNativeCode
Date: Sun, 19 Mar 2023 07:20:25 +0000
Message-ID: <221968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221968
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our gcc-arm-embedded expressions download binaries instead of building from source.  Let's add the appropriate `sourceProvenance` for this kind of thing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221968
base-commit: 281f8736bf87c4c2acfabeee2b277fcc6bdf5a95
