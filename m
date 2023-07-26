From: "hervyqa" <hervyqa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to run espanso-wayland with systemd service?
Date: Wed, 26 Jul 2023 01:28:27 +0000
Message-ID: <245466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245466
X-GitHub-Login: hervyqa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
how to run `espanso-wayland` with systemd service if there is no options `services.espanso.package` to replace `espanso` to `espanso-wayland`?
https://search.nixos.org/options?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=espanso

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
provide options `services.espanso.package` to replace `espanso` to `espanso-wayland`.

### Screenshots
no options `services.espanso.package`

![Screenshot_20230726_082552](https://github.com/NixOS/nixpkgs/assets/45872139/33274cb1-d950-482e-a6ed-f76805cd5cdb)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@kimat
@theHedgehog0

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.05 (Stoat), 23.05.1998.f64b9738da8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(hervyqa): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245466
