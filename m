From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv.hostPlatform.linker == "gold" does nothing
Date: Mon, 23 May 2022 14:30:16 +0000
Message-ID: <174126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174126
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We allow setting `linker = "gold"` in `crossSystem`, but it currently does nothing because it will pick `binutils` as `bintools`, but the derivation itself will ignore that it's supposed to use gold by default.

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174126
