From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd crashed: unable to suspend/shutdown
Date: Sat, 09 Jan 2021 14:47:33 +0000
Message-ID: <108746.c757266565@nixpkgs.nixlore.dev>
In-Reply-To: <108746@nixpkgs.nixlore.dev>
References: <108746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108746#issuecomment-757266565
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well I'm on nixos-unstable and I see current systemd version as 247:

```
systemctl --version
systemd 247 (247)
+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP +LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 -ZSTD +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=unified
```

But perhaps it just doesn't print the patch:

```
readlink /run/current-system/sw/bin/systemctl
/nix/store/4i7s80g57bqha7nna9yqcr50my0fva80-systemd-247.2/bin/systemctl
```
