From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: 13.0 -> 14.0
Date: Sun, 29 Nov 2020 00:45:30 +0000
Message-ID: <105275.c735311333@nixpkgs.nixlore.dev>
In-Reply-To: <105275@nixpkgs.nixlore.dev>
References: <105275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105275#issuecomment-735311333
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had problems running the tests against the staging branch, but ran them against master with the commit cherry-picked:
```
[lukegb@whitby:~/nixpkgs-pa14]$ nix-build nixos/tests/{enlightenment,plasma5,xfce,mpd}.nix
trace: warning: The option `services.xserver.displayManager.lightdm.autoLogin.user' defined in `<unknown-file>' has been renamed to `services.xserver.displayManager.autoLogin.user'.
trace: warning: The option `services.xserver.displayManager.lightdm.autoLogin.enable' defined in `<unknown-file>' has been renamed to `services.xserver.displayManager.autoLogin.enable'.
/nix/store/wqm8irhbf2l2k7xkp5i6isg60dmibh9k-vm-test-run-enlightenment
/nix/store/inv4d1ldgivlrk76lbk62gcbgs4gpr7j-vm-test-run-plasma5
/nix/store/qwpbdl0xyk3bxq1y0nl0zybaiv3yx601-vm-test-run-xfce
/nix/store/z68c3y656w7l1c9fwwccih0yag5m8ngx-vm-test-run-mpd
```
