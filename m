From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: 1.8.5 -> 1.9.0
Date: Tue, 28 Sep 2021 11:46:56 +0000
Message-ID: <139743.c929112948@nixpkgs.nixlore.dev>
In-Reply-To: <139743@nixpkgs.nixlore.dev>
References: <139743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139743#issuecomment-929112948
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work on Ubuntu but that's a generic problem that affects all Chromium/Electron applications (cf. https://discourse.nixos.org/t/cannot-launch-chromium-electron-based-programs-on-ubuntu/15221) and also does not seem to be specific to Nix-built Chromium/Electron applications (cf. https://bugs.launchpad.net/ubuntu/+source/slack/+bug/1943568/comments/6)
```console
$ lsb_release -a
No LSB modules are available.
Distributor ID:	Ubuntu
Description:	Ubuntu 20.04.3 LTS
Release:	20.04
Codename:	focal
$ /nix/store/dqk63iaymn1nkrlg7a4i3nkgbr54i5m2-element-desktop-1.9.0/bin/element-desktop 
Trace/breakpoint trap
```
