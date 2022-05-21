From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gqrx core dumps when saving settings.
Date: Sat, 21 May 2022 08:21:38 +0000
Message-ID: <173848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173848
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`(gqrx:11034): GLib-GIO-ERROR **: 10:19:00.592: No GSettings schemas are installed on the system`
`zsh: trace trap (core dumped)  gqrx`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open gqrx
2. Configure the I/O device
3. Click the save icon

### Expected behavior
It should save the current configuration

### Notify maintainers
 @bjornfor @fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.2-xanmod1, NixOS, 22.05 (Quokka), 22.05pre376824.41ff747f882`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"home-manager, nixos"`
 - channels(quantmint): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173848
