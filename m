From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_18-bin: add support for aarch64-linux
Date: Tue, 20 Sep 2022 08:48:32 +0000
Message-ID: <191800.c1252038333@nixpkgs.nixlore.dev>
In-Reply-To: <191800@nixpkgs.nixlore.dev>
References: <191800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191800#issuecomment-1252038333
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on unstable channel, I updated the channel and added `julia_18-bin` to my configuration, but I get:
```
error: Package ‘julia-bin-1.8.1’ in /nix/store/k5bkr229krm4fbxkamh8sp20xz34jsg9-nixos/nixos/pkgs/development/compilers/julia/1.8-bin.nix:52 is not supported on ‘aarch64-linux’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```
Is this because the channel is not up-to-date with master? How soon can I expect it to be there?
