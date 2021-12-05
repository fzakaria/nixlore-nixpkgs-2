From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpeditor: init at 6.10.1
Date: Sun, 05 Dec 2021 10:20:47 +0000
Message-ID: <148304.c986203203@nixpkgs.nixlore.dev>
In-Reply-To: <148304@nixpkgs.nixlore.dev>
References: <148304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148304#issuecomment-986203203
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed to build on x86_64-darwin, shall we set platforms to linux only?

```
FAILED: CMakeFiles/diff_match_patch.dir/third_party/diff_match_patch/diff_match_patch.cpp.o
/nix/store/vn148wjd5f92yjbmlbz0rbi195daqc8a-clang-wrapper-7.1.0/bin/clang++ -DQT_CORE_LIB -DQT_NO_DEBUG -I/tmp/nix-build-cpeditor-6.9.3.drv-0/source/build -I/tmp/nix-build-cpeditor-6.9.3.drv-0/source -I/tmp/nix-build-cpeditor-6.9.3.drv-0/source/build/diff_match_patch_autogen/include -I/tmp/nix-build-cpeditor-6.9.3.drv-0/source/generated -I/tmp/nix-build-cpeditor-6.9.3.drv-0/source/src -isystem /nix/store/8mkvcnwm55ahy2lra5krhc1zxbicx6wx-qtbase-5.12.10-dev/include/QtCore -isystem /nix/store/8mkvcnwm55ahy2lra5krhc1zxbicx6wx-qtbase-5.12.10-dev/./mkspecs/macx-clang -O3 -DNDEBUG -mmacosx-version-min=10.14 -fPIC -std=gnu++14 -MD -MT CMakeFiles/diff_match_patch.dir/third_party/diff_match_patch/diff_match_patch.cpp.o -MF CMakeFiles/diff_match_patch.dir/third_party/diff_match_patch/diff_match_patch.cpp.o.d -o CMakeFiles/diff_match_patch.dir/third_party/diff_match_patch/diff_match_patch.cpp.o -c /tmp/nix-build-cpeditor-6.9.3.drv-0/source/third_party/diff_match_patch/diff_match_patch.cpp
/tmp/nix-build-cpeditor-6.9.3.drv-0/source/third_party/diff_match_patch/diff_match_patch.cpp:2038:47: error: no member named 'SkipEmptyParts' in namespace 'Qt'
  QStringList text = textline.split("\n", Qt::SkipEmptyParts);
                                          ~~~~^
1 error generated.
```
