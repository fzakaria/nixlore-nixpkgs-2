From: "awooff" <awooff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python flask module crashing when passed the --debug flag
Date: Mon, 18 Dec 2023 19:09:00 +0000
Message-ID: <245450.c1861369795@nixpkgs.nixlore.dev>
In-Reply-To: <245450@nixpkgs.nixlore.dev>
References: <245450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245450#issuecomment-1861369795
X-GitHub-Login: awooff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this issue, is there any progress? I've managed to reproduce the same result, repository is on my [Gitlab](https://gitlab.com/kaelta/kwn/-/blob/main/flake.nix?ref_type=heads)

Here's my metadata:

```bash
kae@akayashi:~/Projects/Ceres/src/processor$ nix run nixpkgs#nix-info
system: "x86_64-linux"
multi-user?: yes
version: nix-env (Nix) 2.18.1
channels(root): "nixpkgs"
nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixpkgs
```
