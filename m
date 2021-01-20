From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] convos: 5.00 -> 5.11
Date: Wed, 20 Jan 2021 01:47:43 +0000
Message-ID: <110054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110054
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/Nordaaker/convos/blob/5.11/Changes

dependencies:
perlPackages.HTTPAcceptLanguage: init at 0.02
perlPackages.LinkEmbedder: 1.15 -> 1.16
perlPackages.Mojolicious: 8.67 -> 8.71
perlPackages.MojoliciousPluginWebpack: 0.13 -> 0.14

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages built:

- abcde
- convos
- perl530Packages.HTTPAcceptLanguage
- perl530Packages.JSONValidator
- perl530Packages.LinkEmbedder
- perl530Packages.Minion
- perl530Packages.MinionBackendSQLite
- perl530Packages.MinionBackendmysql
- perl530Packages.MojoIOLoopForkCall
- perl530Packages.MojoJWT
- perl530Packages.MojoPg
- perl530Packages.MojoRedis
- perl530Packages.MojoSAML
- perl530Packages.MojoSQLite
- perl530Packages.MojoUserAgentCached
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
- perl532Packages.HTTPAcceptLanguage
- perl532Packages.JSONValidator
- perl532Packages.LinkEmbedder
- perl532Packages.Minion
- perl532Packages.MinionBackendSQLite
- perl532Packages.MinionBackendmysql
- perl532Packages.MojoIOLoopForkCall
- perl532Packages.MojoJWT
- perl532Packages.MojoPg
- perl532Packages.MojoRedis
- perl532Packages.MojoSAML
- perl532Packages.MojoSQLite
- perl532Packages.MojoUserAgentCached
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

Tested OK on linux x64 and darwin x64.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110054
base-commit: 35b89f31e380d428dcb83563812d69cdcf11178c
