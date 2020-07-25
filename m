From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Enable Qtile tests
Date: Sat, 25 Jul 2020 20:42:58 +0000
Message-ID: <93837.c663904070@nixpkgs.nixlore.dev>
In-Reply-To: <93837@nixpkgs.nixlore.dev>
References: <93837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93837#issuecomment-663904070
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this time I got:
```
builder for '/nix/store/bznzgdcz5ggz109w2pd0kdcn6dl9fsgv-qtile-0.16.0.drv' failed with exit code 1; last 10 log lines:
  Errors from xkbcomp are not fatal to the X server
  =============================== warnings summary ===============================
  test/widgets/test_misc.py::test_thermalsensor_regex_compatibility
    /build/source/libqtile/utils.py:141: UnixCommandNotFound: No such file or directory: 'sensors'
      warnings.warn(err.strerror, warning)
  
  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  =========================== short test summary info ============================
  ERROR test/test_manager.py::test_match[xephyr0-ManagerConfig] - AssertionErro...
  = 238 passed, 1 skipped, 130 deselected, 1 warning, 1 error in 110.37s (0:01:50) =
cannot build derivation '/nix/store/k7nhspbbwnv3ypfib3a4c5sjf3zmn0y2-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/k7nhspbbwnv3ypfib3a4c5sjf3zmn0y2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/93837
1 package failed to build:
qtile
```
