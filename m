From: "wkordalski" <wkordalski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keyd: keyboard specific configuration
Date: Thu, 06 Jul 2023 09:14:08 +0000
Message-ID: <241867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241867
X-GitHub-Login: wkordalski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently options of keyd service (`service.keyd.*`) allow for creating single configuration file (`/etc/keyd/default.conf`).
I need to apply different configs to different keyboards (which is possible by creating multiple conf files in `/etc/keyd/`).
Could NixOS keyd module expose suitable option(s) for this?

### Notify maintainers

@woojiq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241867
