From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Custom xkb layouts with xkeyboard-config v2.33
Date: Fri, 26 Mar 2021 04:42:19 +0000
Message-ID: <117657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117657
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further to #47764, xkeyboard-config v2.33 will have upstream support for a `custom` layout which means that we can adapt the `extraLayouts` functionality to write to `/etc/xdg` using the same `custom` layout and we no longer need to recompile anything in case of custom layouts. Yeay!

Reference:
https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/merge_requests/189

Cc: @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117657
