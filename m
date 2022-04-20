From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.2.2 -> 2.3.0
Date: Wed, 20 Apr 2022 04:38:50 +0000
Message-ID: <169359.c1103463870@nixpkgs.nixlore.dev>
In-Reply-To: <169359@nixpkgs.nixlore.dev>
References: <169359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169359#issuecomment-1103463870
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results of `nixpkgs-review pr` in x86_64 NixOS:

```
4 packages marked as broken and skipped:
python310Packages.nipype python310Packages.pybids python39Packages.nipype python39Packages.pybids

7 packages failed to build:
expliot intensity-normalization python310Packages.intensity-normalization python310Packages.nitime python310Packages.pynetdicom python39Packages.nitime python39Packages.pynetdicom

14 packages built:
python310Packages.dicom2nifti python310Packages.dipy python310Packages.nibabel python310Packages.nilearn python310Packages.nipy python310Packages.nitransforms python310Packages.pydicom python39Packages.dicom2nifti python39Packages.dipy python39Packages.nibabel python39Packages.nilearn python39Packages.nipy python39Packages.nitransforms python39Packages.pydicom
```

It appears `pynetdicom` (and thus transitively `expliot`) is a new failure.
