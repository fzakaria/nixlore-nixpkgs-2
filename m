From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtile missing some modules
Date: Sun, 14 Nov 2021 21:08:25 +0000
Message-ID: <146026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146026
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:

Note: I'm on the `nixos-unstable` channel.

1. In NixOS config, add `qtile` to `environment.systemPackages`.
2. `nixos-rebuild switch --upgrade`
3. Log into qtile.
4. Run `qtile check`.

```
$ qtile check
checking qtile config file /home/amy/.config/qtile/config.py
stubtest not found, can't type check config file
install it and try again
mypy not found, can't type check config fileinstall it and try again
config file can be loaded by qtile

```
### Expected behavior

I expected qtile to check the configuration file.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

### Notify maintainers
@kamilchm 
@jonringer 

### Metadata

```console
# nix-channel --list
nixos https://nixos.org/channels/nixos-unstable

$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/94n19nsi7xdsna40zl7iy4476kwldlzg-bash-interactive-5.1-p8-dev
copying path '/nix/store/94n19nsi7xdsna40zl7iy4476kwldlzg-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.75, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(amy): `""`
 - channels(root): `"nixos-21.11pre330462.2fa862644fc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: qtile
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146026
