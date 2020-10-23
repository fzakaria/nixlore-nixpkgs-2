From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Fri, 23 Oct 2020 16:28:08 +0000
Message-ID: <101369.c715445166@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-715445166
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to test this PR to check if it fixes https://github.com/NixOS/nixpkgs/issues/98268 or not however I can't build system using
```
nixos-rebuild -I nixpkgs=$NIXPKGS switch
```

Build fails with
```
building Nix...
building the system configuration...
error: attribute 'kinit' missing, at /home/alapshin/workspace/nixpkgs/nixos/modules/services/x11/desktop-managers/plasma5.nix:195:46
(use '--show-trace' to show detailed location information)
```
