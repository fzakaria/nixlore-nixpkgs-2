From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.nibabel: 3.1.1 -> 3.2.0
Date: Wed, 28 Oct 2020 14:18:05 +0000
Message-ID: <101905.c717963959@nixpkgs.nixlore.dev>
In-Reply-To: <101905@nixpkgs.nixlore.dev>
References: <101905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101905#issuecomment-717963959
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 101905` [1](https://github.com/Mic92/nixpkgs-review) run on x86_64-darwin

  1 package failed to build:

- python37Packages.nitime

  16 packages built:

- python37Packages.dcmstack
- python37Packages.dicom2nifti
- python37Packages.dipy
- python37Packages.heudiconv
- python37Packages.nibabel
- python37Packages.nilearn
- python37Packages.nipy
- python37Packages.nipype
- python37Packages.pybids
- python38Packages.dicom2nifti
- python38Packages.dipy
- python38Packages.nibabel
- python38Packages.nilearn
- python38Packages.nipy
- python38Packages.nipype
- python38Packages.pybids
```                                                                                                      nitime/tests/test_viz.py Fatal Python error: Aborted                                                                                                                                                                                                                                                                                                                                    
Current thread 0x000000010c447dc0 (most recent call first):                                                                                                                                   
File "/nix/store/v8k5myj44wkm4zcgg003c7xfh2lgh4xi-python3.7-matplotlib-3.3.1/lib/python3.7/site-packages/matplotlib/backend_bases.py", line 3499 in new_figure_manager_given_figure
File "/nix/store/v8k5myj44wkm4zcgg003c7xfh2lgh4xi-python3.7-matplotlib-3.3.1/lib/python3.7/site-packages/matplotlib/backend_bases.py", line 3494 in new_figure_manager
```
