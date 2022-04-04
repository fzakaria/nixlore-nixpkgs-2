From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weston: weston-launch is not included
Date: Mon, 04 Apr 2022 14:04:09 +0000
Message-ID: <167186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167186
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Weston source code ships with weston-launch, that works like xvfb-run but for wayland apps in X but the weston packaged in nixpkgs doesn't provide it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p weston
2. weston-la<TAB>

### Expected behavior
weston-launch available

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@primeos @dtzWill @cpages

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.14, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/store/f71alr07xb2swc37fiqjr5h416qcs6wr-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167186
