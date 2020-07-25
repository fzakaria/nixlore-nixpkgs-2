From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Enable Qtile tests
Date: Sat, 25 Jul 2020 20:22:41 +0000
Message-ID: <93837.c663902258@nixpkgs.nixlore.dev>
In-Reply-To: <93837@nixpkgs.nixlore.dev>
References: <93837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93837#issuecomment-663902258
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/kgl4w97v1wigabysi9cib1qrn58dl6fm-qtile-0.16.0.drv' failed with exit code 1; last 10 log lines:
    /build/source/libqtile/utils.py:141: UnixCommandNotFound: No such file or directory: 'sensors'
      warnings.warn(err.strerror, warning)
  
  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  FAILED test/test_images.py::test_get_cairo_surface[/build/source/test/data/svg/audio-volume-muted.svg]
  ERROR test/test_manager.py::test_events[xephyr0-ManagerConfig] - AssertionErr...
  ERROR test/test_manager.py::test_adddelgroup[xephyr0-ManagerConfig] - Asserti...
  ERROR test/test_manager.py::test_xeyes[xephyr1-ManagerConfig] - AssertionErro...
  = 1 failed, 265 passed, 14 skipped, 87 deselected, 1 warning, 3 errors in 133.25s (0:02:13) =
```
