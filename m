From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] am2r: init
Date: Fri, 18 Mar 2022 09:40:31 +0000
Message-ID: <164692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164692
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a failed attempt to package AM2R, the unofficial remake of Metroid II: Return of Samus, with community patches that also allow it to run on Linux.
The patch is supposed to be applied with [AM2R Launcher](https://github.com/AM2R-Community-Developers/AM2RLauncher/releases), which gives the result as an AppImage, a format that isn't very NixOS friendly, which is why I thought it was a good idea to make this package. I should have probably packaged the launcher instead... (and patch [this line](https://github.com/AM2R-Community-Developers/AM2RLauncher/blob/3e051adcbf1a2191c8d895b10307c60d8deaa40a/AM2RLauncher/AM2RLauncher/MainForm/MainForm.Methods.cs#L393))

Anyway, the result is unsatisfying, with the executable segfaulting for no reason. There is more than one possible patch though, and by using Multitroid instead the executable does open... but only if you are on the same folder (it didn't do this before, why?). Still, it is playable, so it is sort of a success?

I've lost my will to work on this, and I'm going to close the PR because the end result, while kind of usable, is too inconvenient to use. However, it may be useful to someone.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164692
base-commit: 94000f47f3a21db3e2029d4e5a76bfe6fd24c621
