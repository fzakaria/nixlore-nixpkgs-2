From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No PDF thumbnails in nautilus
Date: Fri, 11 Nov 2022 15:19:25 +0000
Message-ID: <200714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200714
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using nautilus, I'm unable to have the thumbnails for PDF generated. Instead, entries appear in `~/.cache/thumbnails/fail/gnome-thumbnail-factory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open a folder containing a PDF in nautilus.
2. Observe there is no thumbnail for the file shown.

### Expected behavior
PDF thumbnail should be shown instead of the file-type icon.

### Additional context
I have `gnome.nautilus` and `gnome.evince` in `home.packages`. I also tried adding `bubblewrap` since that is mentioned on Arch Wiki page for nautilus, which did not help. I don't use the whole GNOME DE, instead I use nautilus with sway.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7, NixOS, 22.11 (Raccoon), 22.11.20221108.0932685`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1rckgx312r5l2rmfbavm38d5i64w7yc2-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200714
