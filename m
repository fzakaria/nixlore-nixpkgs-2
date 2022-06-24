From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update cli11 and micromamba
Date: Fri, 24 Jun 2022 15:23:34 +0000
Message-ID: <178807.c1165681024@nixpkgs.nixlore.dev>
In-Reply-To: <178807@nixpkgs.nixlore.dev>
References: <178807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178807#issuecomment-1165681024
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, fails building on my machine:

```
$ nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/e229a740e2b8e9a23f00c3fc47caa6d5b85f22da.tar.gz -p micromamba
these 2 derivations will be built:
  /nix/store/6zyn17z7bl23bx4iwj9kd3favkidpjqb-cli11-2.2.0.drv
  /nix/store/vlwl7awi07fzww167l7hwl1snq4f3jda-micromamba-0.24.0.drv
these 6 paths will be fetched (1.68 MiB download, 9.25 MiB unpacked):
  /nix/store/40z0hrx225h38kkdgl7bxzdqyk04m91w-bash-interactive-5.1-p16-man
  /nix/store/gv0gjv6rjd6sy8i6m160cdnvkqyzc5ar-readline-8.1p2
  /nix/store/mzxa5a4ivhkizzass90bs5h8351v3aq2-bash-interactive-5.1-p16-info
  /nix/store/p33b74m6hxpbag21rm1nffg7gzfkm7b5-bash-interactive-5.1-p16-doc
  /nix/store/pmbgaqnvs9qlg7bp0knar9nmh5mcqivx-bash-interactive-5.1-p16
  /nix/store/rlr2vc5v22q5d7w0bdz8qaph1yxpv09p-bash-interactive-5.1-p16-dev
copying path '/nix/store/p33b74m6hxpbag21rm1nffg7gzfkm7b5-bash-interactive-5.1-p16-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/mzxa5a4ivhkizzass90bs5h8351v3aq2-bash-interactive-5.1-p16-info' from 'https://cache.nixos.org'...
copying path '/nix/store/40z0hrx225h38kkdgl7bxzdqyk04m91w-bash-interactive-5.1-p16-man' from 'https://cache.nixos.org'...
copying path '/nix/store/gv0gjv6rjd6sy8i6m160cdnvkqyzc5ar-readline-8.1p2' from 'https://cache.nixos.org'...
building '/nix/store/6zyn17z7bl23bx4iwj9kd3favkidpjqb-cli11-2.2.0.drv'...
unpacking sources
unpacking source archive /nix/store/sf1w8087rrzwyhnawcbdml5skc3ry62a-source
source root is source
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_LOCALEDIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/share/doc/cli11 -DCMAKE_INSTALL_INFODIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/75dsac7cwhrdz0ca7lpql2lampi7g78k-binutils-2.38/bin/ranlib -DCMAKE_AR=/nix/store/75dsac7cwhrdz0ca7lpql2lampi7g78k-binutils-2.38/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/0sj44q6g9hbpv3694r2291br234szvvr-cli11-2.2.0  
-- The CXX compiler identification is GNU 11.3.0
-- Detecting CXX compiler ABI info
copying path '/nix/store/pmbgaqnvs9qlg7bp0knar9nmh5mcqivx-bash-interactive-5.1-p16' from 'https://cache.nixos.org'...
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/0ldkj6mklr9r8fml6927akjdl3zih46m-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- CMake 3.22.3
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE) 
-- Doxygen not found, building docs has been disabled
-- Could NOT find Catch2 (missing: Catch2_DIR)
-- Downloading Catch2
CMake Error at tests/CMakeLists.txt:83 (file):
  file DOWNLOAD HASH mismatch

    for file: [/build/source/build/tests/catch2/catch.hpp]
      expected hash: [ea379c4a3cb5799027b1eb451163dff065a3d641aaba23bf4e24ee6b536bd9bc]
        actual hash: [e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855]
             status: [6;"Couldn't resolve host name"]



CMake Error at tests/CMakeLists.txt:89 (message):
  Could not download
  https://github.com/philsquared/Catch/releases/download/v2.13.7/catch.hpp,
  and Catch2 not found on your system.
-- Configuring incomplete, errors occurred!
```
