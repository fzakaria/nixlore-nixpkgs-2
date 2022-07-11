From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: fix build failure due to wrong install args
Date: Mon, 11 Jul 2022 05:12:50 +0000
Message-ID: <181047.c1179974016@nixpkgs.nixlore.dev>
In-Reply-To: <181047@nixpkgs.nixlore.dev>
References: <181047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181047#issuecomment-1179974016
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to get ofborg to try it but works locally.

```
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#linuxPackages.nvidia_x11
$ ls result/lib/nvidia/wine
_nvngx.dll  nvngx.dll
```
