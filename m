From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kakoune-easymotion hangs out because python isn't installed
Date: Sun, 20 Feb 2022 05:45:34 +0000
Message-ID: <161013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161013
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If python isn't installed, the plugin hangs out when being executed and you're forced to close kakoune.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a file with `kak`
2. Try to execute `easy-motion-b`

### Expected behavior
Easymotion shoudn't hang out.

### Notify maintainers
@Flakebi @vrthra 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.19-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2"`
 - nixpkgs: `/nix/store/mg64g39l6ivp6f352nx0qc11av1q7a99-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161013
