From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice: shell variables passed should be space delimited
Date: Mon, 08 Jun 2020 13:42:24 +0000
Message-ID: <89807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89807
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In libreoffice.nix, we pass environment variables as an array which is not supported when we get structured attributes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89807
