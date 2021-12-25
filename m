From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sw_vers on the host and sw_vers from `darwin.DarwinTools` return different results when run on `macos-11`
Date: Sat, 25 Dec 2021 15:37:08 +0000
Message-ID: <152103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152103
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `/usr/bin/sw_vers`
2. Run `nix shell -f '<nixpkgs>' darwin.DarwinTools -c sw_vers

### Expected behavior

I expect the output of these two commands to be the same if running on the same host

### Screenshots

https://github.com/cpcloud/numbsql/runs/4632305086?check_suite_focus=true#step:5:11

is a CI run where both results are printed out

![image](https://user-images.githubusercontent.com/417981/147388341-7299f47b-4037-4dc0-91b9-ce894cf01d80.png)

### Notify maintainers
@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - nixpkgs: `/nix/store/80lb3j2qn31cxnyazikmvlb39vkp7k21-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152103
