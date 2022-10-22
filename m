From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exwm.extraPackages not availible
Date: Sat, 22 Oct 2022 23:24:46 +0000
Message-ID: <197292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197292
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should that not make vterm availible and idealy also recompile the emacs version used with xwidget support:

     windowManager.exwm.extraPackages =
        epkgs: 
        [
          epkgs.telega
          epkgs.vterm
          epkgs.xwwp
        ];

I don't even have vterm or any of the other packages available nor is emacs compiled with xwidgets support. I see that it installs as example vterm, but it's not there, do I need to get the newer version active, restarted X, that should be enough or not?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197292
