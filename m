From: "abbec" <abbec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zulipchat SSL Error
Date: Tue, 29 Mar 2022 20:17:56 +0000
Message-ID: <166311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166311
X-GitHub-Login: abbec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot connect to the Rust org on zulipchat.com because Zulip throws an SSL error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p zulip --run "zulip"`

### Expected behavior
Zulip can connect to https://rust-lang.zulipchat.com. It works fine when using the official AppImage directly.

### Screenshots
![image](https://user-images.githubusercontent.com/455022/160699123-3eafeb3e-6277-4984-9e5e-7661f7278933.png)

### Notify maintainers
@andersk @jonafato 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.16-200.fc35.x86_64, Fedora Linux, 35 (Workstation Edition)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(abbe): `"home-manager, nixgl, toolbelt"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166311
