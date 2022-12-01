From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: big closure size of gdb due to multitarget
Date: Thu, 01 Dec 2022 17:06:51 +0000
Message-ID: <203962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203962
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since f8741c38cd546e3ff18ce9d708de14ff2aae68ab gdb is always built with `--enable-targets=all`, which makes its out store path almost a gigabyte big.

It would be nice if one could have a version of gdb that is built without that flag, which would reduce its size by 90%,

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203962
