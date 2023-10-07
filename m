From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Sat, 07 Oct 2023 18:24:30 +0000
Message-ID: <251898.c1751788483@nixpkgs.nixlore.dev>
In-Reply-To: <251898@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#issuecomment-1751788483
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes it can:
```
> nix repl -I nixpkgs=/Users/gador/software/git/nixpkgs
nix-repl: :l <nixpkgs>
nix-repl> pkgs.deviceTree.compileDTS
«lambda @ /Users/gador/software/git/nixpkgs/pkgs/os-specific/linux/device-tree/default.nix:6:17»
```
