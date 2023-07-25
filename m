From: "Adamkaram" <Adamkaram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rofi
Date: Tue, 25 Jul 2023 01:56:02 +0000
Message-ID: <245281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245281
X-GitHub-Login: Adamkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


i'm trying to install rofi via nix-env but instead i get error related to bulding stuff that happend also with me when i try to install spotify 


what i did runing this : 
`nix-env -iA nixpkgs.rofi`


and i got this error log : 

error: builder for '/nix/store/rpqra5kgw2x23bqzmn67j1j6s2m9w1b1-rofi-1.7.5.drv' failed with exit code 127;
```
       last 1 log lines:
       > /nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh: line 6: genericBuild: command not found
       For full logs, run 'nix-store -l /nix/store/rpqra5kgw2x23bqzmn67j1j6s2m9w1b1-rofi-1.7.5.drv'.

```
also i've tried to build it again but same : 
`
 nix-build /nix/store/rpqra5kgw2x23bqzmn67j1j6s2m9w1b1-rofi-1.7.5.drv
`
same error :
```

this derivation will be built:
  /nix/store/rpqra5kgw2x23bqzmn67j1j6s2m9w1b1-rofi-1.7.5.drv
building '/nix/store/rpqra5kgw2x23bqzmn67j1j6s2m9w1b1-rofi-1.7.5.drv'...
/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh: line 6: genericBuild: command not found
error: builder for '/nix/store/rpqra5kgw2x23bqzmn67j1j6s2m9w1b1-rofi-1.7.5.drv' failed with exit code 127;
       last 1 log lines:
       > /nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh: line 6: genericBuild: command not found
       For full logs, run 'nix-store -l /nix/store/rpqra5kgw2x23bqzmn67j1j6s2m9w1b1-rofi-1.7.5.drv'.

```




### Metadata

 runing  `nix-shell -p nix-info --run "nix-info -m"` and the result is : 

```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kvk1f2dmckch7y5hgf4ag2zpmdc528cz-nix-info
copying path '/nix/store/kvk1f2dmckch7y5hgf4ag2zpmdc528cz-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-25-generic, Ubuntu, 23.04 (Lunar Lobster), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245281
