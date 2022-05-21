From: "benkio" <benkio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: bluetooth disabled after resume from suspend
Date: Sat, 21 May 2022 19:21:31 +0000
Message-ID: <173189.c1133755446@nixpkgs.nixlore.dev>
In-Reply-To: <173189@nixpkgs.nixlore.dev>
References: <173189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173189#issuecomment-1133755446
X-GitHub-Login: benkio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this happens to me as well, but I don't have pantheon desktop, just I3, @davidak you can remove it from the title :wink: 
I put the outputs of some commands as references:
```
benkio@nixos:~]$ sudo bluetoothctl
[sudo] password for benkio:
Agent registered
[bluetooth]# power on
No default controller available
[bluetooth]# exit

[benkio@nixos:~]$ lsusb |grep Bluetooth
Bus 001 Device 003: ID 04ca:3015 Lite-On Technology Corp. Qualcomm Atheros QCA9377 Bluetooth

[benkio@nixos:~]$ uname --all
Linux nixos 5.15.34 #1-NixOS SMP Wed Apr 13 18:59:28 UTC 2022 x86_64 GNU/Linux

[benkio@nixos:~]$ nixos-version
22.05pre378655.48037fd9042 (Quokka)

[benkio@nixos:~]$ nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
nixos https://nixos.org/channels/nixos-unstable
```
