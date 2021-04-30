From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discord out of date (0.0.13)
Date: Fri, 30 Apr 2021 19:04:48 +0000
Message-ID: <121310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121310
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: discord

current version: 0.0.13
desired version: 0.0.14

###### Notify maintainers

maintainers:

###### Note for maintainers

Even [https://search.nixos.org/packages](https://search.nixos.org/packages?channel=20.09&show=discord&from=0&size=50&sort=relevance&query=discord) states it is up to date and the [package](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/applications/networking/instant-messengers/discord/base.nix) does look like it, with `nix-shell --pure -p discord` I get the old version. There was a commit: https://github.com/NixOS/nixpkgs/commit/dbdc5af9e8145dbc7ffe71cf1c7287d7497f1c16, but somehow, it does not work for me? Maybe this is relevant:

`-> % nix-shell -p nix-info --run "nix-info -m"`
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.5, NixOS, 21.05pre275822.916ee862e87 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre275822.916ee862e87"`
 - channels(sivizius): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121310
