From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muparser: 2.2.3 -> 2.3.2
Date: Thu, 16 Dec 2021 23:38:58 +0000
Message-ID: <150912.c996277748@nixpkgs.nixlore.dev>
In-Reply-To: <150912@nixpkgs.nixlore.dev>
References: <150912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150912#issuecomment-996277748
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/hgbfbh7mx3dsklx15pq5g16bqvxdxgil-muparser-2.3.2.drv' failed with exit code 1; last 10 log lines:
    Could NOT find OpenMP_C (missing: OpenMP_C_FLAGS OpenMP_C_LIB_NAMES)
  Call Stack (most recent call first):
    /nix/store/gcinad2bdm3fkyxjs73vwqy0pq3wr25m-cmake-3.21.2/share/cmake-3.21/Modules/FindPackageHandleStandardArgs.cmake:594 (_FPHSA_FAILURE_MESSAGE)
    /nix/store/gcinad2bdm3fkyxjs73vwqy0pq3wr25m-cmake-3.21.2/share/cmake-3.21/Modules/FindOpenMP.cmake:544 (find_package_handle_standard_args)
    CMakeLists.txt:27 (find_package)


  -- Configuring incomplete, errors occurred!
  See also "/tmp/nix-build-muparser-2.3.2.drv-0/source/build/CMakeFiles/CMakeOutput.log".
  See also "/tmp/nix-build-muparser-2.3.2.drv-0/source/build/CMakeFiles/CMakeError.log".

```
