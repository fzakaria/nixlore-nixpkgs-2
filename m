From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunar cannot send email
Date: Sat, 12 Dec 2020 16:24:40 +0000
Message-ID: <106755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106755
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using thunar to send a file by email fails with "input output error"

**To Reproduce**
Steps to reproduce the behavior:
1. open thunar
2. select a file
3. right click, choose send to, email
4. "Input output error", in journal:
```
Dec 12 17:12:03 nlaptop xsession[8193]: Can't locate URI/Escape.pm in @INC (you may need to install the URI::Escape module) (@INC contains: /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/site_perl/5.32.0/x86_64-linux-thread-multi /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/site_perl/5.32.0 /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/5.32.0/x86_64-linux-thread-multi /nix/store/ifayp0kvijq0n4x0bv51iqrb0yzyz77g-perl-5.32.0/lib/perl5/5.32.0) at /nix/store/p9z4kc099kza9kc365n3ypzdkhn5661h-exo-0.12.11/lib/xfce4/exo/exo-compose-mail line 24.
Dec 12 17:12:03 nlaptop xsession[8193]: BEGIN failed--compilation aborted at /nix/store/p9z4kc099kza9kc365n3ypzdkhn5661h-exo-0.12.11/lib/xfce4/exo/exo-compose-mail line 24
```

**Expected behavior**
My email client shows up


**Additional context**
Will open a PR shortly

**Notify maintainers**
None :(

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.11, NixOS, 20.09.2090.e111e9d4c05 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2090.e111e9d4c05, nixos-20.09-20.09.2090.e111e9d4c05, nixos-hardware, nixos-unstable-21.03pre254279.6f0c00907bb"`
 - channels(symphorien): `"home-manager-20.09"`
 - channels(foo): `"home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106755
