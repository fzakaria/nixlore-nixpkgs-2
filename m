From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sat, 04 Dec 2021 13:03:07 +0000
Message-ID: <142698.c986023934@nixpkgs.nixlore.dev>
In-Reply-To: <142698@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#issuecomment-986023934
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142698` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.mouseinfo
- python38Packages.pyautogui

  21 packages built:

- keepkey_agent (python39Packages.keepkey_agent)
- ledger_agent (python39Packages.ledger_agent)
- onlykey-agent
- python38Packages.keepkey_agent
- python38Packages.ledger_agent
- python38Packages.libagent
- python38Packages.pygetwindow
- python38Packages.pymsgbox
- python38Packages.pyrect
- python38Packages.pyscreeze
- python38Packages.pytweening
- python38Packages.trezor_agent
- python39Packages.libagent
- python39Packages.mouseinfo
- python39Packages.pyautogui
- python39Packages.pygetwindow
- python39Packages.pymsgbox
- python39Packages.pyrect
- python39Packages.pyscreeze
- python39Packages.pytweening
- trezor_agent (python39Packages.trezor_agent)

Error log: http://ix.io/3GYO

Probably MouseInfo is missing `Pillow` dependency (not sure why it needs it either).
