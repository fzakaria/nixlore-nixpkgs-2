From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalendar: 0.4.0 -> 1.0.0
Date: Mon, 14 Feb 2022 18:34:48 +0000
Message-ID: <159991.c1039420776@nixpkgs.nixlore.dev>
In-Reply-To: <159991@nixpkgs.nixlore.dev>
References: <159991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159991#issuecomment-1039420776
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am getting:
```
builder for '/nix/store/gyp46i758ghbkypfcvy2cj699kc8advm-kalendar-1.0.0.drv' failed with exit code 1; last 10 log lines:
    Could NOT find KF5 (missing: QQC2DesktopStyle) (found suitable version
    "5.90.0", minimum required is "5.88.0")
  Call Stack (most recent call first):
    /nix/store/sgsvy949kd2sr2vsxcffz5jkv855rmib-cmake-3.22.2/share/cmake-3.22/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
    /nix/store/vr9wvs7gvqkz30m8jchxp5vsyqvr4qb4-extra-cmake-modules-5.90.0/share/ECM/find-modules/FindKF5.cmake:93 (find_package_handle_standard_args)
    CMakeLists.txt:49 (find_package)


  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
```
