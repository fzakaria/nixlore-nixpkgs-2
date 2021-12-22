From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vifm` help page is broken
Date: Wed, 22 Dec 2021 22:14:34 +0000
Message-ID: <151841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151841
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Typing `:help` in `vifm` (with `vim` or `neovim` installed) leads to the following error in `vim`:

```
Error detected while processing command line:                                                                                           
E149: Sorry, no help for vifm-app.txt                                                                                                   
```

### Steps To Reproduce
1. Add `vifm` or `vifm-full` to your system packages
2. Add `vim` or `neovim` to your system packages
3. Open `vifm`
4. Type `:help`

### Expected behavior

I would expect the documentation to be readable.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@7c6f434c 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11pre293089.1c2986bbb80"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151841
