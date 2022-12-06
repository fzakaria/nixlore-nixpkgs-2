From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.72.0 -> 1.73.0
Date: Tue, 06 Dec 2022 17:13:46 +0000
Message-ID: <204817.c1339703282@nixpkgs.nixlore.dev>
In-Reply-To: <204817@nixpkgs.nixlore.dev>
References: <204817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204817#issuecomment-1339703282
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't build on aarch64-darwin, so no reason to wait for ofBorg.

```
error: Package ‘python3.10-pyopenssl-22.1.0’ in /home/hexa/git/nixos/master/pkgs/development/python-modules/pyopenssl/default.nix:78 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
