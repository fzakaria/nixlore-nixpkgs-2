From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootstrap-tools: disable iconv for the `hello` test
Date: Tue, 08 Feb 2022 00:06:15 +0000
Message-ID: <158517.c1032070393@nixpkgs.nixlore.dev>
In-Reply-To: <158517@nixpkgs.nixlore.dev>
References: <158517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158517#issuecomment-1032070393
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command posted above gave me:

```
...
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 69519 Killed: 9               install_name_tool -add_rpath $out/lib $i
patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/bin/yes
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1339: 69520 Killed: 9               install_name_tool -add_rpath $out/lib $i
Patching /nix/store/7ghl9k8flichlcjgbi3p7011qz32hqis-unpack/lib/libLLVM.dylib
/nix/store/8i6hvwmrj5cn7gnvnacwdzgz6kmzshxd-stdenv-darwin/setup: line 1348: 69529 Killed: 9               install_name_tool -id "$(dirname $i)/$(basename $id)" $i
builder for '/nix/store/7hqwvbck1bkki936gfinnq3vza93hp0f-unpack.drv' failed with exit code 137
cannot build derivation '/nix/store/waf5z9xpl7nkz5k25m1z2x501yprbhr6-test.drv': 1 dependencies couldn't be built
error: build of '/nix/store/waf5z9xpl7nkz5k25m1z2x501yprbhr6-test.drv' failed
```
