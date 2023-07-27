From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bitscope tools don't seem to work
Date: Thu, 27 Jul 2023 12:43:04 +0000
Message-ID: <245730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245730
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
None of the Bitscope tools seem to work for me.
https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/science/electronics/bitscope/packages.nix

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-shell -p bitscope.meter`
2. Try to run `bitscope.meter` (according to https://search.nixos.org/packages)
3. See that it wasn't found.
4. Try to run `bitscope-meter-2.0.FK22G`
5. Get error message `bwrap: Can't chdir to /path/you/was/in: No such file or directory`

### Expected behavior
The Bitscope Meter UI opens

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

I'm on today's NixOS Unstable

### Notify maintainers

@vidbina, @bjornfor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11.20230725.ef99fa5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245730
