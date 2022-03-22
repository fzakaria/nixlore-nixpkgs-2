From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add --no-flake switch
Date: Tue, 22 Mar 2022 18:02:40 +0000
Message-ID: <162802.c1075456022@nixpkgs.nixlore.dev>
In-Reply-To: <162802@nixpkgs.nixlore.dev>
References: <162802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162802#issuecomment-1075456022
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work:

```
> ./result/bin/nixos-rebuild test
building the system configuration...
error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
> ./result/bin/nixos-rebuild test --no-flake
building Nix...
^Cerror (ignored): error: interrupted by the user
