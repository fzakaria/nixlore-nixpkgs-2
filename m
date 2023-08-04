From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitk broken on darwin (probably tcl/tk issue)
Date: Fri, 04 Aug 2023 06:27:38 +0000
Message-ID: <247075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247075
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gitk WIndow appears with no data.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install gitk from 23.05
2. Run ``gitk`` from directory with git repo.

### Expected behavior
Information concerning the git repo should appear.

### Screenshots

https://github.com/NixOS/nixpkgs/assets/112729/1bb39039-efc5-472d-adbd-426df91daed4

### Additional context
Possibly similar to #13377, not sure.

### Notify maintainers

@primeos @wmertens @globin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"

these 2 paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/54kggphb574mqgq5hmii0zk82613qj82-DarwinTools-1
  /nix/store/4zlpnskr149hbnql0m7gscrgsgvkr1s9-nix-info
copying path '/nix/store/54kggphb574mqgq5hmii0zk82613qj82-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/4zlpnskr149hbnql0m7gscrgsgvkr1s9-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247075
