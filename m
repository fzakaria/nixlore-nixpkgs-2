From: "kutyel" <kutyel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.watchdog 2.0.0 is broken on darwin
Date: Mon, 07 Jun 2021 11:50:21 +0000
Message-ID: <113777.c855859287@nixpkgs.nixlore.dev>
In-Reply-To: <113777@nixpkgs.nixlore.dev>
References: <113777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113777#issuecomment-855859287
X-GitHub-Login: kutyel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happens with **watchdog@2.1.1**:
```sh
error: Package ‘python3.8-watchdog-2.1.1’ in /nix/store/p6wjywj33a1nj7lnbsb43kar52d6dmvy-nixpkgs-src/pkgs/development/python-modules/watchdog/default.nix:42 is marked as broken, refusing to evaluate.

a) To temporarily allow broken packages, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_BROKEN=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
make: *** [nix-shell] Error 1
```
