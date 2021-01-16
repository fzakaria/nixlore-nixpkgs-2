From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.9.4 -> 0.10.0
Date: Sat, 16 Jan 2021 21:32:26 +0000
Message-ID: <109532.c761675331@nixpkgs.nixlore.dev>
In-Reply-To: <109532@nixpkgs.nixlore.dev>
References: <109532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109532#issuecomment-761675331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 109532` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python37Packages.tokenizers
- python37Packages.transformers
- python38Packages.tokenizers
- python38Packages.transformers
```
rootdir: /private/tmp/nix-build-tokenizers-0.10.0.drv-0/source/bindings/python
collected 117 items / 1 error / 116 selected

==================================== ERRORS ====================================
__ ERROR collecting tests/documentation/test_tutorial_train_from_iterators.py __
tests/documentation/test_tutorial_train_from_iterators.py:4: in <module>
    import datasets
/nix/store/janmd6006jr9kmxipkc22g0g09b9j0n7-python3.8-datasets-1.1.2/lib/python3.8/site-packages/datasets/__init__.py:27: in <module>
    from .arrow_dataset import Dataset, concatenate_datasets
/nix/store/janmd6006jr9kmxipkc22g0g09b9j0n7-python3.8-datasets-1.1.2/lib/python3.8/site-packages/datasets/arrow_dataset.py:40: in <module>
    from .arrow_reader import ArrowReader
/nix/store/janmd6006jr9kmxipkc22g0g09b9j0n7-python3.8-datasets-1.1.2/lib/python3.8/site-packages/datasets/arrow_reader.py:31: in <module>
    from .utils import cached_path, logging
/nix/store/janmd6006jr9kmxipkc22g0g09b9j0n7-python3.8-datasets-1.1.2/lib/python3.8/site-packages/datasets/utils/__init__.py:20: in <module>
    from .download_manager import DownloadManager, GenerateMode
/nix/store/janmd6006jr9kmxipkc22g0g09b9j0n7-python3.8-datasets-1.1.2/lib/python3.8/site-packages/datasets/utils/download_manager.py:25: in <module>
    from .file_utils import HF_DATASETS_CACHE, cached_path, get_from_cache, hash_url_to_filename
/nix/store/janmd6006jr9kmxipkc22g0g09b9j0n7-python3.8-datasets-1.1.2/lib/python3.8/site-packages/datasets/utils/file_utils.py:118: in <module>
    os.makedirs(HF_MODULES_CACHE, exist_ok=True)
/nix/store/wsv9iz7p87a72blxkj24828vm4ibb9in-python3-3.8.6/lib/python3.8/os.py:213: in makedirs
    makedirs(head, exist_ok=exist_ok)
/nix/store/wsv9iz7p87a72blxkj24828vm4ibb9in-python3-3.8.6/lib/python3.8/os.py:213: in makedirs
    makedirs(head, exist_ok=exist_ok)
/nix/store/wsv9iz7p87a72blxkj24828vm4ibb9in-python3-3.8.6/lib/python3.8/os.py:213: in makedirs
    makedirs(head, exist_ok=exist_ok)
/nix/store/wsv9iz7p87a72blxkj24828vm4ibb9in-python3-3.8.6/lib/python3.8/os.py:223: in makedirs
    mkdir(name, mode)
E   PermissionError: [Errno 1] Operation not permitted: '/homeless-shelter'
=============================== warnings summary ===============================
tests/bindings/test_processors.py:150
  /private/tmp/nix-build-tokenizers-0.10.0.drv-0/source/bindings/python/tests/bindings/test_processors.py:150: DeprecationWarning: invalid escape sequence \(
    with pytest.raises(Exception, match="Missing SpecialToken\(s\) with id\(s\)"):

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
ERROR tests/documentation/test_tutorial_train_from_iterators.py - PermissionE...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 2.78s ==========================
builder for '/nix/store/hkbpqdw9f0p77rwy4g1l2yg8in82jp5v-tokenizers-0.10.0.drv' failed with exit code 2
cannot build derivation '/nix/store/zix4mw1ar77xjrjdr66jsx4d8s37vaw0-python3.8-transformers-4.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zix4mw1ar77xjrjdr66jsx4d8s37vaw0-python3.8-transformers-4.1.1.drv' failed
```
