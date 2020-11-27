From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Fri, 27 Nov 2020 13:38:06 +0000
Message-ID: <104658.c734839258@nixpkgs.nixlore.dev>
In-Reply-To: <104658@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#issuecomment-734839258
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> full build log: [fars.ee/1Ria](https://fars.ee/1Ria)
> The GCC version in use is 9.3.0.

@poscat0x04 
Maybe here:
```log
libime> -- Downloading 'https://download.fcitx-im.org/data/table.tar.gz' to '/build/source/data/table.tar.gz'...
libime> -- Downloading 'https://download.fcitx-im.org/data/lm_sc.3gm.arpa-20140820.tar.bz2' to '/build/source/data/lm_sc.3gm.arpa-20140820.tar.bz2'...
libime> -- Downloading 'https://download.fcitx-im.org/data/dict.utf8-20200715.tar.xz' to '/build/source/data/dict.utf8-20200715.tar.xz'...
libime> CMake Error at table-dict-download-download.cmake:3 (file):
libime>   file DOWNLOAD HASH mismatch
libime>     for file: [/build/source/data/table.tar.gz]
libime>       expected hash: [6196053c724125e3ae3d8bd6b2f9172d0c83b65b0d410d3cde63b7a8d6ab87b7]
libime>         actual hash: [e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855]
libime>              status: [6;"Couldn't resolve host name"]
libime> CMake Error at opengram-lm-download-download.cmake:3 (file):
libime>   file DOWNLOAD HASH mismatch
libime>     for file: [/build/source/data/lm_sc.3gm.arpa-20140820.tar.bz2]
libime>       expected hash: [751bab7c55ea93a2cedfb0fbb7eb09f67d4da9c2c55496e5f31eb8580f1d1e2f]
libime>         actual hash: [e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855]
libime>              status: [6;"Couldn't resolve host name"]
libime> CMake Error at opengram-dict-download-download.cmake:3 (file):
libime>   file DOWNLOAD HASH mismatch
libime>     for file: [/build/source/data/dict.utf8-20200715.tar.xz]
libime>       expected hash: [23c36cd4df6de17f66bf2dfc453ec6c773641a479b6020c9e787552489c9c7d2]
libime>         actual hash: [e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855]
libime>              status: [6;"Couldn't resolve host name"]
libime> make[2]: *** [data/CMakeFiles/table-dict-download.dir/build.make:79: data/CMakeFiles/table-dict-download] Error 1
libime> make[2]: Leaving directory '/build/source/build'
libime> make[1]: *** [CMakeFiles/Makefile2:1360: data/CMakeFiles/table-dict-download.dir/all] Error 2
libime> make[1]: *** Waiting for unfinished jobs....
libime> make[2]: *** [data/CMakeFiles/opengram-lm-download.dir/build.make:79: data/CMakeFiles/opengram-lm-download] Error 1
libime> make[2]: Leaving directory '/build/source/build'
libime> make[1]: *** [CMakeFiles/Makefile2:1251: data/CMakeFiles/opengram-lm-download.dir/all] Error 2
libime> make[2]: *** [data/CMakeFiles/opengram-dict-download.dir/build.make:79: data/CMakeFiles/opengram-dict-download] Error 1
libime> make[2]: Leaving directory '/build/source/build'
libime> make[1]: *** [CMakeFiles/Makefile2:1139: data/CMakeFiles/opengram-dict-download.dir/all] Error 2
```
