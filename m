From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GDM spams errors.
Date: Mon, 27 Sep 2021 19:50:47 +0000
Message-ID: <139654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139654
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Gdm constanty spams multiple times on journal.

https://gist.github.com/quantmint/cd6e65b411f471c62b2a4eb05f9a6139

### Steps to reproduce the behavior:
Enable wayland gdm.

### Additional context
I use wayland gdm to launch sway.

### Notify maintainers
@hedning @dasj19 @maxeaubrey 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.7-xanmod1-cacule, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre318500.51bcdc4cdaa"`
 - channels(quantmint): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnome.gdm
# a list of nixos modules affected by the problem
module: services.xserver.displayManager.gdm.enable, services.xserver.displayManager.gdm.wayland
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139654
