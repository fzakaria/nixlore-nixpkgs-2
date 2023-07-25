From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Tue, 25 Jul 2023 19:33:10 +0000
Message-ID: <229475.c1650417846@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-1650417846
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages use their own `node-packages.nix` and should also be repackaged if possible:

- [ ] base16-builder (@garbas)
- [ ] elmPackages
- [ ] ethercalc https://github.com/NixOS/nixpkgs/pull/249605
- [x] fx_cast_bridge https://github.com/NixOS/nixpkgs/pull/245562
- [ ] n8n (@freezeboy @K900)
- [ ] netlify-cli https://github.com/NixOS/nixpkgs/pull/243664
- [x] karma #245953
- [ ] ldgallery (@pacien)
- [ ] mx-puppet-discord (@arcnmx @expipiplus1)
- [ ] onlykey (@kalbasit)
- [ ] playwright-test (@teto @kalekseev)
- [x] polaris-web https://github.com/NixOS/nixpkgs/pull/245489
- [x] psitransfer https://github.com/NixOS/nixpkgs/pull/245426
- [ ] whitebophir (@iblech)
