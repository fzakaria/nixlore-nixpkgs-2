From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix bundle doesn't work together with buildFHSUserEnv
Date: Thu, 03 Mar 2022 06:37:23 +0000
Message-ID: <162585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162585
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`nix bundle` doesn't work together with `buildFHSUserEnv`

### Steps To Reproduce
Steps to reproduce the behavior:
1. wget [venv-py37.nix](https://gist.githubusercontent.com/luochen1990/030ddc18716e5b8b14374621be524d9a/raw/9338de1174b23747fe70cbd4b7b85f67765352d8/venv-py37.nix)
2. run `nix bundle -f ./venv-py37.nix` (this might take minutes)
3. run `./venv-py37`

### Expected behavior

Enter bash successfully.

### Screenshots
![image](https://user-images.githubusercontent.com/2309868/156509714-db36465e-fc5a-4ea6-bc2d-24a85c8bad7c.png)

### Additional context
nothing

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.16.3-zen1, NixOS, 22.05 (Quokka)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.4pre20211006_53e4794`
- channels(root): `"n-22.05pre346355.d5dae6569ea, nixos-22.05pre346355.d5dae6569ea, nixpkgs-22.05pre346086.e5a50e8f299"`
- channels(lc): `"n-21.11pre325514.a4bf4434570, nixos-21.11pre325514.a4bf4434570"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162585
