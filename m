From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libadwaita: 1.0.0.alpha.3 -> 1.0.0.alpha.4
Date: Wed, 22 Dec 2021 15:43:33 +0000
Message-ID: <151757.c999675180@nixpkgs.nixlore.dev>
In-Reply-To: <151757@nixpkgs.nixlore.dev>
References: <151757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151757#issuecomment-999675180
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone who runs GNOME on their system try running `authenticator` after this upgrade?
```
NIXPKGS_ALLOW_BROKEN=1 nix-build -A authenticator && ./result/bin/authenticator
```
Also see https://github.com/NixOS/nixpkgs/pull/149454.
cc @bobby285271
