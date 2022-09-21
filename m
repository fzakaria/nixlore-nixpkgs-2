From: "tyoc213" <tyoc213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell -p julia doesnt work on osx
Date: Wed, 21 Sep 2022 05:30:38 +0000
Message-ID: <192218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192218
X-GitHub-Login: tyoc213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On osx 12.6 (21G115) executing`nix-shell -p julia` will throw the error

```
error: Package ‘julia-1.5.4’ in /nix/store/qn9krwzkk4z9bkbvdd9mqn6an3yskx2y-nixpkgs/nixpkgs/pkgs/development/compilers/julia/1.5.nix:138 is marked as broken, refusing to evaluate.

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
(use '--show-trace' to show detailed location information)
```

**Expected behavior**

I want to use julia via `nix-shell`

```
nix-env --version
nix-env (Nix) 2.11.1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192218
