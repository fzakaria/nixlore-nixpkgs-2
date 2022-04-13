From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niwidgets: init at 0.2.2
Date: Wed, 13 Apr 2022 05:15:04 +0000
Message-ID: <168423.c1097567468@nixpkgs.nixlore.dev>
In-Reply-To: <168423@nixpkgs.nixlore.dev>
References: <168423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168423#issuecomment-1097567468
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results of `nixpkgs-review pr` on x64 Linux:
```
error: builder for '/nix/store/j4sahn2primmfn8plqy50jc48knnbk63-python3.10-ipyvolume-0.5.2.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/yw8yb6x8iad55hnwr77ch198864qbjrw-python3.10-ipyvolume-0.5.2/lib/python3.10/site-packages/ipyvolume/__init__.py", line 4, in <module>
       >     from . import styles
       >   File "/nix/store/yw8yb6x8iad55hnwr77ch198864qbjrw-python3.10-ipyvolume-0.5.2/lib/python3.10/site-packages/ipyvolume/styles.py", line 56, in <module>
       >     utils.dict_deep_update(default, _defaults)
       >   File "/nix/store/yw8yb6x8iad55hnwr77ch198864qbjrw-python3.10-ipyvolume-0.5.2/lib/python3.10/site-packages/ipyvolume/utils.py", line 19, in dict_deep_update
       >     if isinstance(v, collections.Mapping):
       > AttributeError: module 'collections' has no attribute 'Mapping'
       For full logs, run 'nix log /nix/store/j4sahn2primmfn8plqy50jc48knnbk63-python3.10-ipyvolume-0.5.2.drv'.
error: 1 dependencies of derivation '/nix/store/sds3d5gydk8afm23b0rgyx0f3bsv5ycl-python3.10-niwidgets-0.2.2.drv' failed to build
error: builder for '/nix/store/b4p1afagb34pb2xqs1hgw3jhhgfpa2d6-python3.9-ipyvolume-0.5.2.drv' failed with exit code 1;
       last 10 log lines:
       >     from . import datasets
       >   File "/nix/store/qp7wchxnk5rirfn0vi3qpy8d75iry0q8-python3.9-ipyvolume-0.5.2/lib/python3.9/site-packages/ipyvolume/datasets.py", line 8, in <module>
       >     os.makedirs(data_dir)
       >   File "/nix/store/bvzpppawf2naqv3qhxqv66jxaq3iaxyj-python3-3.9.11/lib/python3.9/os.py", line 215, in makedirs
       >     makedirs(head, exist_ok=exist_ok)
       >   File "/nix/store/bvzpppawf2naqv3qhxqv66jxaq3iaxyj-python3-3.9.11/lib/python3.9/os.py", line 215, in makedirs
       >     makedirs(head, exist_ok=exist_ok)
       >   File "/nix/store/bvzpppawf2naqv3qhxqv66jxaq3iaxyj-python3-3.9.11/lib/python3.9/os.py", line 225, in makedirs
       >     mkdir(name, mode)
       > PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
       For full logs, run 'nix log /nix/store/b4p1afagb34pb2xqs1hgw3jhhgfpa2d6-python3.9-ipyvolume-0.5.2.drv'.
error: 1 dependencies of derivation '/nix/store/f0w74rqqv96izgsyc6l6pb4zf3qawp4f-python3.9-niwidgets-0.2.2.drv' failed to build
error: 4 dependencies of derivation '/nix/store/dphl08azjvwc1550f7ynqimv5livc801-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/168423

4 packages failed to build:
python310Packages.ipyvolume python310Packages.niwidgets python39Packages.ipyvolume python39Packages.niwidgets

4 packages built:
python310Packages.ipywebrtc python310Packages.pythreejs python39Packages.ipywebrtc python39Packages.pythreejs
```
