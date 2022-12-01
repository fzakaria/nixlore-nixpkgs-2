From: "Dines97" <Dines97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?"bash:_export:_`RANL=C4=B0B=3Dranlib':_not_a_valid_identifier"_?= =?utf-8?q?error_on_any_nix-shell_operation?=
Date: Thu, 01 Dec 2022 12:11:41 +0000
Message-ID: <203914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203914
X-GitHub-Login: Dines97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Pretty much all information in the title. Any nix-shell operation produce this error "bash: export: `RANLİB=ranlib': not a valid identifier"

### Steps To Reproduce
1. nix-shell -p neofetch
2. See error in console

### Expected behavior
Nix shell with with given package

### Screenshots
![image](https://user-images.githubusercontent.com/19364873/205049430-055d76cc-8ced-4804-834f-82d8bd99eb96.png)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Funny thing i can't run this command this way :D. It also didn't work

```console
➜  ~ nix-shell -p nix-info --run "nix-info -m"
/nix/store/1d6ian3r8kdzspw8hacjhl3xkp40g1lj-binutils-wrapper-2.39/nix-support/setup-hook: line 134: export: `RANLİB=ranlib': not a valid identifier
➜  ~ nix-shell -p nix-info
bash: export: `RANLİB=ranlib': not a valid identifier
# Added nix-info to list of packages
➜  ~ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.80, NixOS, 22.11 (Raccoon), 22.11.20221130.596a8e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(denis): `""`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203914
