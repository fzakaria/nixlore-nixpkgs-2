From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] nixos/hardware/hackrf: new module
Date: Mon, 07 Feb 2022 10:25:01 +0000
Message-ID: <158097.c1031307362@nixpkgs.nixlore.dev>
In-Reply-To: <158097@nixpkgs.nixlore.dev>
References: <158097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158097#issuecomment-1031307362
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you test a reboot after a `nixos-rebuild switch` ?

just to be clear. What steps I need to do?
```
1. nixos-rebuild -I nixpkgs=https://github.com/nixos/nixpkgs/tarball/backport-152770-to-release-21.11 test
2. nixos-rebuild switch
3. reboot
```
Is it enough?
