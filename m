From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] neovim-qt: add qtsvg depedency
Date: Wed, 25 Aug 2021 16:42:40 +0000
Message-ID: <135683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135683
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QtSvg is required by neovim-qt: https://github.com/equalsraf/neovim-qt/blob/master/CMakeLists.txt#L137

However, qtbase does not provide it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135683
base-commit: b5f2c5f132e05537330f1ba668e57e809a2e1ad6
