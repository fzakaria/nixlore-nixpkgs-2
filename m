From: "mbledkowski" <mbledkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spotify failing to build when updating
Date: Thu, 16 Feb 2023 14:45:52 +0000
Message-ID: <216649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216649
X-GitHub-Login: mbledkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I use `sudo nixos-rebuild switch --upgrade` on my NixOS system, I get the following error:
```console
ln: failed to create symbolic link './spotify': File exists
error: builder for '/nix/store/aqwhrhr5dfyz8p1i4b6l28d5l32fhnx3-spotify-1.1.84.716.gc5f8b819.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/dxbkvhfx3vc36ls2jqcyf54h3mib9pla-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qa3vx4rjigp32pq0kpq2sd42ki03l7iw-spotify-1.1.84.716.gc5f8b819_fish-completions.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-nerdfonts-2.3.3.drv-7': Directory not empty
error: 1 dependencies of derivation '/nix/store/q3pg4b47x7dmmcy0llfyga1n2j8xxcpv-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7v583qihlfnjjad4a0065n4690ap9j0n-nixos-system-jupiter-23.05pre454549.545c7a31e5d.drv' failed to build
```

My NixOS configuration is available in the https://github.com/mbledkowski/dotfiles in `jupiter/etc/nixos` folder.

### Notify maintainers

@edolstra
@ftrvxmtrx
@sheenobu
@laMudri
@timokau
@Ma27

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10-zen1, NixOS, 23.05 (Stoat), 23.05pre452935.724bfc08923`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(mble): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216649
