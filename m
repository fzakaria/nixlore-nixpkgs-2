From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jade: explicitly disable parallel builds
Date: Thu, 23 Dec 2021 23:30:27 +0000
Message-ID: <151927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151927
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change enabling parallel builds fails as:

    ld: cannot find -lsp
    ld: cannot find -lspgrove

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151927
base-commit: 85b6f5299c2f3a58c5c3a40043e4f80e324806cb
