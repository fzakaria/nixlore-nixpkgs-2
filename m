From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `./pkgs/development/node-packages/generate.sh` never ends
Date: Wed, 17 May 2023 11:56:08 +0000
Message-ID: <232411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232411
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Well, it actually ends at some point, but after an extreme amount of hours.

Now, https://github.com/NixOS/nixpkgs/pull/221164 has conflicts and I just can't find the time to update the PR (not because I don't have time, but because the script always takes longer than my work schedule).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `"@prettier/plugin-xml"` to `node-packages.json`
2. Run `./pkgs/development/node-packages/generate.sh`

### Expected behavior
That file only has about 400 packages. It shouldn't take so many hours to complete!

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/8pfc9wfmn73bfz4ha0wmxvggk2wy9mpk-nix-info
copying path '/nix/store/8pfc9wfmn73bfz4ha0wmxvggk2wy9mpk-nix-info' from 'ssh://eu.nixbuild.net'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.15-300.fc38.x86_64, Fedora Linux, 38.20230515.0 (Silverblue), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(yajo): `"nixpkgs"`
 - nixpkgs: `/var/home/yajo/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232411
