From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python310Packages.pydicom: 2.3.1 -> 2.4.2
Date: Sun, 13 Aug 2023 16:31:00 +0000
Message-ID: <248944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248944
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python310Packages.deid: 0.3.21 -> 0.3.22

## Description of changes

Routine update.

Results of `nixpkgs-review` on x86-64_NixOS:
```
6 packages failed to build:
intensity-normalization intensity-normalization.dist python311Packages.intensity-normalization python311Packages.intensity-normalization.dist python311Packages.pynetdicom python311Packages.pynetdicom.dist

84 packages built:
expliot expliot.dist python310Packages.dcmstack python310Packages.dcmstack.dist python310Packages.deid python310Packages.deid.dist python310Packages.dicom-numpy python310Packages.dicom-numpy.dist python310Packages.dicom2nifti python310Packages.dicom2nifti.dist python310Packages.dicomweb-client python310Packages.dicomweb-client.dist python310Packages.dipy python310Packages.dipy.dist python310Packages.heudiconv python310Packages.heudiconv.dist python310Packages.nibabel python310Packages.nibabel.dist python310Packages.nilearn python310Packages.nilearn.dist python310Packages.nipy python310Packages.nipy.dist python310Packages.nipype python310Packages.nipype.dist python310Packages.nitime python310Packages.nitime.dist python310Packages.nitransforms python310Packages.nitransforms.dist python310Packages.pybids python310Packages.pybids.dist python310Packages.pydicom python310Packages.pydicom-seg python310Packages.pydicom-seg.dist python310Packages.pydicom.dist python310Packages.pymedio python310Packages.pymedio.dist python310Packages.pynetdicom python310Packages.pynetdicom.dist python310Packages.pyorthanc python310Packages.pyorthanc.dist python310Packages.torchio python310Packages.torchio.dist python310Packages.xnatpy python310Packages.xnatpy.dist python311Packages.dcmstack python311Packages.dcmstack.dist python311Packages.deid python311Packages.deid.dist python311Packages.dicom-numpy python311Packages.dicom-numpy.dist python311Packages.dicom2nifti python311Packages.dicom2nifti.dist python311Packages.dicomweb-client python311Packages.dicomweb-client.dist python311Packages.dipy python311Packages.dipy.dist python311Packages.heudiconv python311Packages.heudiconv.dist python311Packages.nibabel python311Packages.nibabel.dist python311Packages.nilearn python311Packages.nilearn.dist python311Packages.nipy python311Packages.nipy.dist python311Packages.nipype python311Packages.nipype.dist python311Packages.nitime python311Packages.nitime.dist python311Packages.nitransforms python311Packages.nitransforms.dist python311Packages.pybids python311Packages.pybids.dist python311Packages.pydicom python311Packages.pydicom-seg python311Packages.pydicom-seg.dist python311Packages.pydicom.dist python311Packages.pymedio python311Packages.pymedio.dist python311Packages.pyorthanc python311Packages.pyorthanc.dist python311Packages.torchio python311Packages.torchio.dist python311Packages.xnatpy python311Packages.xnatpy.dist
```

Looks like all the failures (`intensity-normaliztion` and `python311Packages.pynetdicom`) are pre-existing and unrelated.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/248944
base-commit: 0bbfea460a953cdb9e086ae3cbb654e27ca771d1
