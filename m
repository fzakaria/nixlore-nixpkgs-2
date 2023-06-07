From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vte:_0.72.1_=E2=86=92_0.72.2?=
Date: Wed, 07 Jun 2023 14:59:57 +0000
Message-ID: <236464.c1581005211@nixpkgs.nixlore.dev>
In-Reply-To: <236464@nixpkgs.nixlore.dev>
References: <236464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236464#issuecomment-1581005211
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For .passthru.tests, [mlterm also fails on Hydra and is a recent regression](https://hydra.nixos.org/job/nixpkgs/trunk/mlterm.x86_64-linux), cc `@Atemu` `@doronbehar`

Edit: looking at the log, I guess that adding the missing openssl _somewhere_ might help.

---

(Built the mlterm test on 3575231, this bump really shouldn't break things...)

@ofborg build vte vte-gtk4
@ofborg test terminal-emulators.gnome-terminal
@ofborg test terminal-emulators.lxterminal
@ofborg test terminal-emulators.roxterm
@ofborg test terminal-emulators.sakura
@ofborg test terminal-emulators.stupidterm
@ofborg test terminal-emulators.terminator
@ofborg test terminal-emulators.termite
@ofborg test terminal-emulators.xfce4-terminal
