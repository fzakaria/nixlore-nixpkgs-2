From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ipfs:_0.10.0_=E2=86=92_0.11.0?=
Date: Sat, 11 Dec 2021 14:16:31 +0000
Message-ID: <150072.c991658888@nixpkgs.nixlore.dev>
In-Reply-To: <150072@nixpkgs.nixlore.dev>
References: <150072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150072#issuecomment-991658888
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/hkf0j0gikp7w46jwajjvdal3863dlfch-python3.8-ipfshttpclient-0.8.0a2.drv' failed with exit code 1; last 10 log lines:
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  XPASS test/functional/test_files.py::test_nocopy_with_raw_leaves_file Reports "cannot add filestore references outside ipfs root"
  XPASS test/functional/test_files.py::test_nocopy_with_default_raw_leaves_file Reports "cannot add filestore references outside ipfs root"
  FAILED test/functional/test_pubsub.py::test_publish_subscribe - ipfshttpclien...
  FAILED test/functional/test_pubsub.py::test_ls - ipfshttpclient.exceptions.Er...
  ======= 2 failed, 264 passed, 2 xpassed, 1 warning in 190.88s (0:03:10) ========
  IPFS daemon printed extra messages:
        Received interrupt signal, shutting down...
    (Hit ctrl-c again to force-shutdown the daemon.)
```

Similar errors on nixos x86_64
