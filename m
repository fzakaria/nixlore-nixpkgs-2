From: "little-dude" <little-dude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gns3-server`: Could not find a version that satisfies the requirement async-timeout==3.0.1
Date: Sat, 11 Dec 2021 16:01:30 +0000
Message-ID: <150269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150269
X-GitHub-Login: little-dude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On nixos-unstable, the `gns3-server` package does not install:

### Steps To Reproduce

```
nix-env -iA nixos.gns3-server
```

### Expected behavior

`gns3-server` is installed

### Notify maintainers

No maintainer but pinging @fabaff  who last touched `gns3/server.nix`

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯  nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/4i653qmy6rs7r3m6zh60j0nwnnc5gi6k-bash-interactive-5.1-p12-dev
copying path '/nix/store/4i653qmy6rs7r3m6zh60j0nwnnc5gi6k-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-22.05pre335501.c71f061c68b"`
 - channels(little-dude): `"home-manager, nixos-22.05pre337103.581d2d6c9cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150269
