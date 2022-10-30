From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swift-im: build only uses 1 core
Date: Sun, 30 Oct 2022 16:27:35 +0000
Message-ID: <198669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198669
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build .#swift-im --rebuild` - takes forever

swift-im should probably have `enableParallelBuilding` set to true since it's very slow otherwise.

Maybe scons' setup hook should treat that as default on instead like some of the other build systems?

cc @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198669
