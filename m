From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.Mojolicious: 8.63 -> 8.67
Date: Mon, 07 Dec 2020 04:33:10 +0000
Message-ID: <106136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106136
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://metacpan.org/source/SRI/Mojolicious-8.67/Changes

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages built:

- abcde
- convos
- perl530Packages.JSONValidator
- perl530Packages.LinkEmbedder
- perl530Packages.Minion
- perl530Packages.MinionBackendSQLite
- perl530Packages.MinionBackendmysql
- perl530Packages.MojoIOLoopForkCall
- perl530Packages.MojoJWT
- perl530Packages.MojoPg
- perl530Packages.MojoRedis
- perl530Packages.MojoSQLite
- perl530Packages.Mojolicious
- perl530Packages.MojoliciousPluginAssetPack
- perl530Packages.MojoliciousPluginGravatar
- perl530Packages.MojoliciousPluginMail
- perl530Packages.MojoliciousPluginOpenAPI
- perl530Packages.MojoliciousPluginStatus
- perl530Packages.MojoliciousPluginTextExceptions
- perl530Packages.MojoliciousPluginWebpack
- perl530Packages.Mojomysql
- perl530Packages.MusicBrainz
- perl530Packages.OpenAPIClient
- perl532Packages.JSONValidator
- perl532Packages.LinkEmbedder
- perl532Packages.Minion
- perl532Packages.MinionBackendSQLite
- perl532Packages.MinionBackendmysql
- perl532Packages.MojoIOLoopForkCall
- perl532Packages.MojoJWT
- perl532Packages.MojoPg
- perl532Packages.MojoRedis
- perl532Packages.MojoSQLite
- perl532Packages.Mojolicious
- perl532Packages.MojoliciousPluginAssetPack
- perl532Packages.MojoliciousPluginGravatar
- perl532Packages.MojoliciousPluginMail
- perl532Packages.MojoliciousPluginOpenAPI
- perl532Packages.MojoliciousPluginStatus
- perl532Packages.MojoliciousPluginTextExceptions
- perl532Packages.MojoliciousPluginWebpack
- perl532Packages.Mojomysql
- perl532Packages.MusicBrainz
- perl532Packages.OpenAPIClient

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106136
base-commit: 732cc5c147089db05781352d31e848a821b4536d
