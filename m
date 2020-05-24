From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openttd: Use XDG specification?
Date: Sun, 24 May 2020 08:57:42 +0000
Message-ID: <88760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88760
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

OpenTTD as it is currently packaged does not support the XDG base directory specification.
According to https://bugs.openttd.org/task/6630 OpenTTD can support it if libxdg-basedir is available.
I've tested this locally and indeed it works if I add libxdg_basedir to the buildInputs.
But, adding this would be surprising behaviour to current users, since OpenTTD may suddenly start looking in a different place for its mods and saves and such.
Is this something we'd want to change in nixpkgs, or maybe hide it behind a flag? I can open a PR for it but I'd also be happy leaving it in my local config.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88760
