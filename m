From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plasma5: reduce overlapping withs
Date: Wed, 18 May 2022 23:03:37 +0000
Message-ID: <172777.r977736975@nixpkgs.nixlore.dev>
In-Reply-To: <172777@nixpkgs.nixlore.dev>
References: <172777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172777#pullrequestreview-977736975
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
artturin@nixos ~/nixpkgs (git)-[plasma5-with] % nix build ".#nixosTests.plasma5"
error: undefined variable 'frameworkintegration'

       at /nix/store/5zqhrc1ic6dmqp5cqlk503kdg7hr6hcv-source/nixos/modules/services/x11/desktop-managers/plasma5.nix:266:11:

          265|         [
          266|           frameworkintegration
             |           ^
          267|           kactivities
(use '--show-trace' to show detailed location information)
```
