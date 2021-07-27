From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: use system fmt
Date: Tue, 27 Jul 2021 17:41:36 +0000
Message-ID: <131691.c887704520@nixpkgs.nixlore.dev>
In-Reply-To: <131691@nixpkgs.nixlore.dev>
References: <131691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131691#issuecomment-887704520
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't apply [revert patch](https://github.com/nmeum/android-tools/commit/b8639dc9f72c3bbfbc11da1acb2aca0eca310b59.patch) on release tarball. Build fails with 
```
error: builder for '/nix/store/zsw8zp96j6rnihd44l12mnjq6qd2rjph-android-tools-31.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > patching sources
       > applying patch /nix/store/9sadns2qwir7j25vr6bh0ismn709dqi4-b8639dc9f72c3bbfbc11da1acb2aca0eca310b59.patch
       > patching file .github/workflows/build.yml
       > patching file .gitmodules
       > patching file README.md
       > patching file vendor/CMakeLists.fastboot.txt
       > patching file vendor/CMakeLists.libandroidfw.txt
       > patching file vendor/CMakeLists.txt
       > File vendor/fmtlib is not a regular file -- refusing to patch
       > 1 out of 1 hunk ignored -- saving rejects to file vendor/fmtlib.rej
       For full logs, run 'nix log /nix/store/zsw8zp96j6rnihd44l12mnjq6qd2rjph-android-tools-31.0.2.drv'.
```
Can't find a workaround to apply. :(
~~Also revert commit belongs to my fork of the build-system which we probably don't want.~~
