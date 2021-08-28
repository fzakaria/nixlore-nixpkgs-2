From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/desktop-manager/none: add option to run XDG autostart files
Date: Sat, 28 Aug 2021 12:32:51 +0000
Message-ID: <127367.c907620406@nixpkgs.nixlore.dev>
In-Reply-To: <127367@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367#issuecomment-907620406
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of this PR is to provide a sane *default* for WM-only users. Currently no autostart files is executed by default. After this PR, they *are* executed by systemd if systemd support them. IMO, there is no "behavior change". If user already uses other program like [dex](https://github.com/jceb/dex) to run their autostart files, they are not affected.

Well, yes, the behavior of systemd *should* be noted somewhere. I'm not sure if it's the best place to put them in the description of `services.xserver.desktopManager.runXdgAutostartIfNone`.
