From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_rocm: 4.0.0 -> 4.0.1
Date: Fri, 29 Jan 2021 20:40:45 +0000
Message-ID: <111171.c770038194@nixpkgs.nixlore.dev>
In-Reply-To: <111171@nixpkgs.nixlore.dev>
References: <111171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111171#issuecomment-770038194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111171` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages built:

- luxcorerender
- rocclr
- rocm-comgr
- rocm-device-libs
- rocm-opencl-icd
- rocm-opencl-runtime
- rocm-runtime

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

rocclr:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern 'set(ROCCLR_EXPORTS_FILE "${CMAKE_CURRENT_BINARY_DIR}/amdrocclr_staticTargets.cmake")' doesn't match anything in file 'CMakeLists.txt'
substituteStream(): WARNING: pattern 'find_library( OpenCL REQUIRED' doesn't match anything in file 'CMakeLists.txt'
```
Please check the offending substituteInPlace for typos or changes in source.
