From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] write-qt-apps-hook.sh: use make-binary-wrapper for significant speedups
Date: Wed, 26 Apr 2023 21:17:07 +0000
Message-ID: <225881.c1524057015@nixpkgs.nixlore.dev>
In-Reply-To: <225881@nixpkgs.nixlore.dev>
References: <225881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225881#issuecomment-1524057015
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think tdesktop is broken now?

```
❄ ❯ objdump -x =telegram-desktop
objdump: warning: /run/current-system/sw/bin/telegram-desktop has a section extending past end of file
objdump: /run/current-system/sw/bin/telegram-desktop: file format not recognized
```
