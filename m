From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zathura cannot load libpdf-mupdf.so
Date: Fri, 13 Nov 2020 16:54:22 +0000
Message-ID: <103723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103723
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Zathura fails to open PDFs with the following error:

```
$ zathura resources-for-statistical-methods-supporting-googles-ad-business.pdf
error: Could not load plugin '/nix/store/59pdfd8z2k672n9dviclq600k13gadjq-zathura-with-plugins-0.4.5/lib/zathura/libpdf-mupdf.so' (/nix/store/59pdfd8z2k672n9dviclq600k13gadjq-zathura-with-plugins-0.4.5/lib/zathura/libpdf-mupdf.so: undefined symbol: jpeg_resync_to_restart).
```

**To Reproduce**
Steps to reproduce the behavior:
1. Try to open a PDF

**Expected behavior**
It should load the PDF.

**Screenshots**
N/A

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@grwlf @globin @TethysSvensson

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.8, NixOS, 21.03pre251971.a371c107116 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre251971.a371c107116"`
 - channels(sumner): `"nixos-21.03pre251971.a371c107116, nixpkgs-21.03pre251971.a371c107116"`
 - nixpkgs: `/home/sumner/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

Please let me know if you need additional information!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103723
