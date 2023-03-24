From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt5.overrideScope': only add when allowAliases is enabled
Date: Fri, 24 Mar 2023 18:14:40 +0000
Message-ID: <222928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222928
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it will spam pkgs traversal (e.g. update.nix).

Introduced in 2cbbef006b5b48dc9428d3caa99f853fedc6bfe7

cc @Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222928
base-commit: 3d4dead3d5b4ac521cd0f959f6f17ec48e4b68ef
