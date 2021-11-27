From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Sat, 27 Nov 2021 14:32:48 +0000
Message-ID: <147596.c980636643@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-980636643
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm observing the same issue. Attempting to start the waydroid session gives the following errors.

```
$ waydroid session start
[14:28:06] Failed to add service waydroidclipboard: -1
[14:28:06] Failed to add service waydroidusermonitor: -1
```

The setup is a little bit unusual here though, as it's on a NixOS guest running in virt-manager with virtio for 3d acceleration. The nixpkgs is also at 73369f8:

```
$ nix flake metadata
Resolved URL:  git+file:///etc/nixos
Locked URL:    git+file:///etc/nixos?ref=master&rev=1743b14ded01c066c9386f1a614c95dfe14bc86f
Description:   Experimental flakes NixOS config
Path:          /nix/store/bdz0n2zj79wjgy2wk6y8645y1g28r209-source
Revision:      1743b14ded01c066c9386f1a614c95dfe14bc86f
Revisions:     4
Last modified: 2021-11-27 14:18:38
Inputs:
└───nixpkgs: github:nixos/nixpkgs/73369f8d0864854d1acfa7f1e6217f7d6b6e3fa1
```
