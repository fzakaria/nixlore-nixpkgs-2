From: "legendofa" <legendofa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unityhub projects do not start properly, reoccuring bug
Date: Tue, 14 Jun 2022 13:31:52 +0000
Message-ID: <177641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177641
X-GitHub-Login: legendofa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The bug, steps to reproduce and behavior exactly matches the description in issue:  #109354

`icu clang` are included as dependencies in unityhub version `2.3.2` of most current one on the nix 22.05 unstable branch.

### Notify maintainers
@tesq0

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka), 22.05.851.dab6df51387`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

If there is any information that would help resolving this let me know.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177641
