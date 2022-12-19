From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/man-db: use nativeBuildInputs
Date: Mon, 19 Dec 2022 15:55:27 +0000
Message-ID: <206709.r1223139613@nixpkgs.nixlore.dev>
In-Reply-To: <206709@nixpkgs.nixlore.dev>
References: <206709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206709#pullrequestreview-1223139613
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

confirmed splicing works

```
nix-repl> nixosConfigurations.cross-vm.options.documentation.man.man-db.package.default.__spliced
{ buildBuild = «derivation /nix/store/wq42c87nayl6wmwzdccmrnap7vfjd1j9-man-db-2.11.1.drv»; buildHost = «derivation /nix/store/wq42c87nayl6wmwzdccmrnap7vfjd1j9-man-db-2.11.1.drv»; buildTarget = «derivation /nix/store/wq42c87nayl6wmwzdccmrnap7vfjd1j9-man-db-2.11.1.drv»; hostHost = «derivation /nix/store/i4shlgz9vfx7qrvjd6d69hrj1rzwl2ha-man-db-aarch64-unknown-linux-gnu-2.11.1.drv»; hostTarget = «derivation /nix/store/i4shlgz9vfx7qrvjd6d69hrj1rzwl2ha-man-db-aarch64-unknown-linux-gnu-2.11.1.drv»; }
```

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
