From: "0xdhrv" <0xdhrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Wed, 29 Mar 2023 04:57:26 +0000
Message-ID: <149791.c1487945484@nixpkgs.nixlore.dev>
In-Reply-To: <149791@nixpkgs.nixlore.dev>
References: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791#issuecomment-1487945484
X-GitHub-Login: 0xdhrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also causes issues with home-manager installation:
```text
Creating initial Home Manager generation...

/nix/store/mvj4y4lbwxfx8vxa2s66wd7dsd4x1zdj-home-manager/bin/home-manager: line 90: NIX_PATH: unbound variable
Uh oh, the installation failed! Please create an issue at

    https://github.com/nix-community/home-manager/issues

if the error seems to be the fault of Home Manager.
home-manager installed successfully
```
