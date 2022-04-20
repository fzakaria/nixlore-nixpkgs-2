From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweaks: "Suspend when lid closed" option leaks store path in home directory
Date: Wed, 20 Apr 2022 05:01:04 +0000
Message-ID: <140336.c1103473119@nixpkgs.nixlore.dev>
In-Reply-To: <140336@nixpkgs.nixlore.dev>
References: <140336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140336#issuecomment-1103473119
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still there:
```
$ grep /nix/store .config/autostart/ignore-lid-switch-tweak.desktop
Exec=/nix/store/1qqza43n3wzxgjdhyr0a6q0ibpxg8bsb-gnome-tweaks-40.0/libexec/gnome-tweak-tool-lid-inhibitor
```
