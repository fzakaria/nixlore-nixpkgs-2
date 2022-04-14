From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nautilus : Extensions broken ?
Date: Thu, 14 Apr 2022 17:25:59 +0000
Message-ID: <168651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168651
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems that many extensions are not working on Nautilus right now. In the right-click menu, I don't have a "Share" option, "Send to" is also missing, `mat2` integration is not there either, `nautilus-open-any-terminal` same thing.

I started a Pop_OS! virtual machine, which was running GNOME 40, and I could see the "Share" and "Send to" options, I did not test the rest though.

Then, I started a Fedora virtual machine, which was running GNOME 42, and encountered the same problems as above (at least with Share and Send to), so I assume this is a problem with recent versions of GNOME/Nautilus. Opening for tracking.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Nautilus and see if you have the "Share" and "Send To" options when you right-click on a file/folder.

### Expected behavior
Extensions should work.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.27-xanmod1-tt, NixOS, 22.05 (Quokka), 22.05.20220413.ff9efb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2"`
 - nixpkgs: `/nix/store/1mq6ivn9y8zkjljiy66d4xjjhlhq0h3r-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168651
