From: "drnfc" <drnfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tessen returning pass-otp not installed when trying to read oath
Date: Tue, 13 Jun 2023 03:50:59 +0000
Message-ID: <237474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237474
X-GitHub-Login: drnfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to use pass-otp with tessen, it returns pass-otp not installed

### Steps To Reproduce
Steps to reproduce the behavior:
1. open tessen
2. select a password that utilizes otp
3. tessen returns error

### Expected behavior
tessen returns the 6 charactor otp code

### Notify maintainers
@monaaraj
however, they no longer seem to exist on github,

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5-xanmod1, NixOS, 23.11 (Tapir), 23.11.20230611.75a5ebf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237474
