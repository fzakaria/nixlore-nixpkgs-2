From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: 13.0 -> 14.0
Date: Sun, 29 Nov 2020 17:29:56 +0000
Message-ID: <105275.c735428188@nixpkgs.nixlore.dev>
In-Reply-To: <105275@nixpkgs.nixlore.dev>
References: <105275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105275#issuecomment-735428188
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[lukegb@whitby:~/nixpkgs-pa14]$ git describe
18.09-beta-104084-gd29428523ee

[lukegb@whitby:~/nixpkgs-pa14]$ nix-build nixos/tests/{enlightenment,plasma5,xfce,mpd}.nix 
trace: warning: The option `services.xserver.displayManager.lightdm.autoLogin.user' defined in `<unknown-file>' has been renamed to `services.xserver.displayManager.autoLogin.user'.
trace: warning: The option `services.xserver.displayManager.lightdm.autoLogin.enable' defined in `<unknown-file>' has been renamed to `services.xserver.displayManager.autoLogin.enable'.
/nix/store/z6g8jq4s1ia7pxl5mpmr6d90vbyh19c9-vm-test-run-enlightenment
/nix/store/k1ssn9yys91xs1x168zj380wjva2c195-vm-test-run-plasma5
/nix/store/gg0raf7w1zj36d504ga8aj97vy2jhyda-vm-test-run-xfce
/nix/store/j9vvjiw8sfl477pdndn8y1dca03d0267-vm-test-run-mpd
```
