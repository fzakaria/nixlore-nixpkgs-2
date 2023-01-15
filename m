From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: support freeform settings
Date: Sun, 15 Jan 2023 20:22:10 +0000
Message-ID: <193757.c1383242626@nixpkgs.nixlore.dev>
In-Reply-To: <193757@nixpkgs.nixlore.dev>
References: <193757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193757#issuecomment-1383242626
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's blocking evaluation: https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors
EDIT: trivial reproducer:
```
$ nix eval -f. nixosTests.openssh.outPath
error: The option `nodes.server.services.openssh.settings' is used but not defined.
```
