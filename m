From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] realmd: init
Date: Mon, 11 Jul 2022 19:14:47 +0000
Message-ID: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of changes

Fix #180043

Status Update 24 Nov 2023: [See this comment](https://github.com/NixOS/nixpkgs/pull/181145#issuecomment-1826176185)

## Things done

- Add realmd package.
- Add necessary nixos module.

# Pending changes:
- [ ] Enable polkit and sssd as a part of our enable option.
- [ ] Fix config file paths (perhaps use /run/current-system)
- [ ] More testing

----

- Built on platform(s)
  - [X] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181145
base-commit: a89d38d49814e94e5ad7fd8276b117f69c0cf93b
