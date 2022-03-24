From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 01:57:05 +0000
Message-ID: <165540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Documents the `_module.args` option, motivated by [many usages in Flakes](https://discourse.nixos.org/t/accessing-flake-outputs-in-the-flake-itself/14662/6?u=infinisil), especially with the [deprecation of extraArgs](https://github.com/NixOS/nixpkgs/pull/148315)

Click for screenshot of the documentation
![Screen Shot 2022-03-24 at 14 33 07](https://user-images.githubusercontent.com/20525370/159927397-b6b2179f-38df-4b82-a937-87f2a55fd0bb.png)

Ping @roberth

###### Things done

- [x] Built the manual with `nix-build nixos/release.nix -A manualHTML.x86_64-linux` and checked the resulting `result/share/doc/nixos/options.html`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165540
base-commit: f712cdd62e0e6763897096e62627f72061b2e6a3
