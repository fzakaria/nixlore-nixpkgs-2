From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `crystal.buildCrystalPackage` not running scripts
Date: Sat, 21 Jan 2023 09:29:27 +0000
Message-ID: <211897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211897
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put an `ls -al` in the `preBuild` of #195395
2. Try to build #195395
3. Notice that there is no `bin` even though the `postInstall` script in the dependency gi-crystal creates `bin`

### Expected behavior
The `postInstall` script from gi-crystal is run.

### Additional context
I need the `bin/gi-crystal` to generate bindings for Collision.

### Notify maintainers
@david50407 @manveru @peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[annaaurora@LenOwO:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05.20230105.a518c77`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - channels(annaaurora): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211897
