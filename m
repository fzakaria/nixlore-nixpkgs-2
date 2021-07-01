From: "heisenberg33" <heisenberg33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dmesg --human` doesn't work (no paging)
Date: Thu, 01 Jul 2021 19:46:15 +0000
Message-ID: <128914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128914
X-GitHub-Login: heisenberg33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/issues/13470#issuecomment-680702220:

> `dmesg -H` (or `dmesg --human`) spawns `less` by default, or the executable pointed to by the `PAGER` env var.  It **won't work** with the current value of `less -R`, because no executable can be found with that exact name.  See [1] for the actual logic.

> So, +1 to this PR, which fixes the issue.

> 1: https://github.com/karelzak/util-linux/blob/master/lib/pager.c#L210

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128914
