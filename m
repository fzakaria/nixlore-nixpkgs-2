From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] nixos/hardware/hackrf: new module
Date: Mon, 07 Feb 2022 10:40:57 +0000
Message-ID: <158097.c1031321991@nixpkgs.nixlore.dev>
In-Reply-To: <158097@nixpkgs.nixlore.dev>
References: <158097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158097#issuecomment-1031321991
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, just change the test in the first command to a switch and skip the second

basically:
```
1. nixos-rebuild -I nixpkgs=https://github.com/nixos/nixpkgs/tarball/backport-152770-to-release-21.11 switch
2. reboot

```
