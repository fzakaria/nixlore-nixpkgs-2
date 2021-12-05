From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] afterstep: explicitly disable parallel builds
Date: Sun, 05 Dec 2021 17:51:35 +0000
Message-ID: <148748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148748
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change enabling parallel builds fails as:

    ld: cannot find ../libAfterConf/libAfterConf.a: No such file or directory

---
GitHub: https://github.com/NixOS/nixpkgs/pull/148748
base-commit: 3f47d85f942b9cece1b28c106f60e7ecef7d261d
