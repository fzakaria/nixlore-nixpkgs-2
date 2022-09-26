From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] imlib2: support webp by default, use full package in image viewers
Date: Mon, 26 Sep 2022 21:27:49 +0000
Message-ID: <193096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193096
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/186492 made some formats opt-in but didn't actually opt them in anywhere, so e.g. feh just lost webp support for no reason.

I completely agree with @jtojnar in https://github.com/NixOS/nixpkgs/pull/186492/files#r950566813 that an image library should support as many formats as possible by default. I am not sure where the 200 MB they talk about come from though, since even the full package only weighs 1.5 MB (vs 1.2 MB for the minimal one).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193096
base-commit: bfff65312a6aa29310f1fc0d495b8eb52fbe6d0d
