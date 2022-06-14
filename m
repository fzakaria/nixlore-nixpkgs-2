From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DisplayCAL Python 3
Date: Tue, 14 Jun 2022 09:30:41 +0000
Message-ID: <177623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177623
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

.`aliases.nix`
```nix
throw "displaycal has been removed from nixpkgs, as it hasn't migrated to python3"; # Added 2022-01-12
```

A few months back the project was removed because Python 2 was removed, and the Pillow lib was insecure too. This project is a revival of the project but under Python 3. In fact they have stated: "Everything should be working now".

DisplayCAL is a tool for many color-related tasks; from the docs:

* Calibration + Characterization (Profiling).
* Installing the created ICC profile both locally and system-wide (requires root permissions).
* Profile Info window is now fully working (on some systems we still have an issue related to default values https://github.com/eoyilmaz/displaycal-py3/issues/67).
* Measurement report creation.
* Creating, displaying and uploading Colorimeter Corrections.
* Measuring and reporting display uniformity.
* Creating charts with Test Chart Editor and creating diagnostic 3d data.
* Creating 3D LUTs.
* Creating synthetic ICC profiles.

**Metadata**

* homepage URL: https://github.com/eoyilmaz/displaycal-py3
* source URL: https://github.com/eoyilmaz/displaycal-py3
* license: GPL 3.0
* platforms: unsure, but at least Linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177623
