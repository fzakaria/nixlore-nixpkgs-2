From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xivauncher
Date: Tue, 02 May 2023 20:29:11 +0000
Message-ID: <229476.c1532106993@nixpkgs.nixlore.dev>
In-Reply-To: <229476@nixpkgs.nixlore.dev>
References: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476#issuecomment-1532106993
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit fails for me: 

```console
nixpkgs (e3652e0) 
❯ nix-build -A xivlauncher
these 9 derivations will be built:
  /nix/store/041lz5rijcxnsjnv3jd59zf44i7347h1-dotnet-fixup-hook.drv
  /nix/store/vwhkq28l0h6zhdcj2fsn0gxms8wf853y-XIVLauncher-1.0.3-nuget-deps.drv
  /nix/store/saj8hkbz7k1mmzf4w52aq7x59nj3c57s-XIVLauncher-1.0.3-dependencies-source.drv
  /nix/store/bv8134w1ll052f7mkmd6cdas15k7qk11-XIVLauncher-1.0.3-nuget-source.drv
  /nix/store/ndhk9jlmzf8pr3cn6vln38i2r1aj1c4n-dotnet-check-hook.drv
  /nix/store/y16k8nxpxz8zzifg63wxq7fzzm1l49w7-source.drv
  /nix/store/y42b1xzkyqagn71d8fc0w2qvgbfwnm4q-xivlauncher.desktop.drv
  /nix/store/zgic8dqp80bg8p0k89g0dysmms7cjdb7-dotnet-configure-hook.drv
  /nix/store/qcga3ca7s5lp8h4pvyd7smqcmbvdglyx-XIVLauncher-1.0.3.drv
these 16 paths will be fetched (917.49 MiB download, 1352.57 MiB unpacked):
  /nix/store/0vnihcby4ird8dwbqcl4dxbp4zqcj7bv-make-shell-wrapper-hook
  /nix/store/1f105vz6hf6fgv7bc5m71iq8pg908r5s-copy-desktop-items-hook
  /nix/store/715n8aaghhlvw57nk5i48nh7a5pajdc6-gst-plugins-ugly-1.20.3-dev
  /nix/store/8i76xilfd3s4cbxv8nndgjcl7hfknn97-gstreamer-1.20.3-dev
  /nix/store/b1gqghikz5pa84gr3hwr48p8sxahyx1j-Nuget-6.3.1.1
  /nix/store/dpcyg8x7i9124f8nsw2gby4npr1xcibg-dotnet-build-hook
  /nix/store/dx80k13p25ry0mz31n4f2b5v9mhkbh23-gst-plugins-good-1.20.3-dev
  /nix/store/fy0w0hvncs4mnj2vjv2vc6nwla8rwnv3-gst-libav-1.20.3-dev
  /nix/store/kiccylqmqy9n8k05mvcv38bi1pgsg6a0-git-minimal-2.39.2
  /nix/store/kzsks85yjy6p48ybf62sxhnh6f5569c3-gst-plugins-base-1.20.3-dev
  /nix/store/ngnbbyr13mw5lg1ssvdkf6adbzd8081i-gst-plugins-bad-1.20.3-dev
  /nix/store/r04bnvsq19hpds9i7cdrlzcn2cbrs701-dotnet-sdk-6.0.407
  /nix/store/r1f63r7hny4qkqff6agz0fvyspik32iz-xml2-0.5
  /nix/store/xfn8j7h0x8yaa276nc6sdhkhni01dd4j-dotnet-sdk-6.0.407-source
  /nix/store/xs0lhfb70s6blif46bmib0qq77782m8x-die-hook
  /nix/store/z1dph2iy98s6ylnzqaw37yxlg87wv1x7-dotnet-install-hook
copying path '/nix/store/1f105vz6hf6fgv7bc5m71iq8pg908r5s-copy-desktop-items-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/xs0lhfb70s6blif46bmib0qq77782m8x-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/r04bnvsq19hpds9i7cdrlzcn2cbrs701-dotnet-sdk-6.0.407' from 'https://cache.nixos.org'...
copying path '/nix/store/fy0w0hvncs4mnj2vjv2vc6nwla8rwnv3-gst-libav-1.20.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ngnbbyr13mw5lg1ssvdkf6adbzd8081i-gst-plugins-bad-1.20.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/dx80k13p25ry0mz31n4f2b5v9mhkbh23-gst-plugins-good-1.20.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/715n8aaghhlvw57nk5i48nh7a5pajdc6-gst-plugins-ugly-1.20.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8i76xilfd3s4cbxv8nndgjcl7hfknn97-gstreamer-1.20.3-dev' from 'https://cache.nixos.org'...
building '/nix/store/y42b1xzkyqagn71d8fc0w2qvgbfwnm4q-xivlauncher.desktop.drv'...
copying path '/nix/store/xfn8j7h0x8yaa276nc6sdhkhni01dd4j-dotnet-sdk-6.0.407-source' from 'https://cache.nixos.org'...
building '/nix/store/041lz5rijcxnsjnv3jd59zf44i7347h1-dotnet-fixup-hook.drv'...
copying path '/nix/store/kiccylqmqy9n8k05mvcv38bi1pgsg6a0-git-minimal-2.39.2' from 'https://cache.nixos.org'...
copying path '/nix/store/b1gqghikz5pa84gr3hwr48p8sxahyx1j-Nuget-6.3.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/r1f63r7hny4qkqff6agz0fvyspik32iz-xml2-0.5' from 'https://cache.nixos.org'...
building '/nix/store/vwhkq28l0h6zhdcj2fsn0gxms8wf853y-XIVLauncher-1.0.3-nuget-deps.drv'...
copying path '/nix/store/kzsks85yjy6p48ybf62sxhnh6f5569c3-gst-plugins-base-1.20.3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0vnihcby4ird8dwbqcl4dxbp4zqcj7bv-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
building '/nix/store/saj8hkbz7k1mmzf4w52aq7x59nj3c57s-XIVLauncher-1.0.3-dependencies-source.drv'...
building '/nix/store/y16k8nxpxz8zzifg63wxq7fzzm1l49w7-source.drv'...
exporting https://github.com/goatcorp/XIVLauncher.Core.git (rev 1.0.3) into /nix/store/k0kx0gzrcy1zwmia4b615a8ybwqxm9c2-source
/nix/store/z91202lpbgihd3n45ppwy9ax23m25h7b-stdenv-linux/setup: line 1560:     7 Segmentation fault      (core dumped) nuget init "/nix/store/083aryq202lc26m5gqq0g6j1cjr9zcjg-XIVLauncher-1.0.3-nuget-deps" "$out/lib"
error: builder for '/nix/store/saj8hkbz7k1mmzf4w52aq7x59nj3c57s-XIVLauncher-1.0.3-dependencies-source.drv' failed with exit code 139;
       last 1 log lines:
       > /nix/store/z91202lpbgihd3n45ppwy9ax23m25h7b-stdenv-linux/setup: line 1560:     7 Segmentation fault      (core dumped) nuget init "/nix/store/083aryq202lc26m5gqq0g6j1cjr9zcjg-XIVLauncher-1.0.3-nuget-deps" "$out/lib"
       For full logs, run 'nix log /nix/store/saj8hkbz7k1mmzf4w52aq7x59nj3c57s-XIVLauncher-1.0.3-dependencies-source.drv'.
error: 1 dependencies of derivation '/nix/store/bv8134w1ll052f7mkmd6cdas15k7qk11-XIVLauncher-1.0.3-nuget-source.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zgic8dqp80bg8p0k89g0dysmms7cjdb7-dotnet-configure-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qcga3ca7s5lp8h4pvyd7smqcmbvdglyx-XIVLauncher-1.0.3.drv' failed to build

```

and here is the second commit

```console
nixpkgs (b04b334) 
❯ nix-build -A xivlauncher
these 14 derivations will be built:
  /nix/store/nsc0vkayka73cqw123wzblp0r9h9b8zl-libva-minimal-1.8.3.drv
  /nix/store/36kxj2s6lj6wc29k5bcniwmgpp7agm68-libva-1.8.3.drv
  /nix/store/b6695g5f13gp1yfp6c16fyfdg4xadpz5-libIDL-0.8.14.drv
  /nix/store/kcs5flm6dram53rrrwa4sicc5zd36plp-ORBit2-2.14.19.drv
  /nix/store/vbzprkdxy12ac6dwzipz9a3rsrji32ah-gconf-3.2.6.drv
  /nix/store/0i8zbbg89n42mfc3ci7znnylmgdxfm3b-steam-run-usr-multi.drv
  /nix/store/p7mb65kxz97s88a8jg9iiqaq158hsc8v-steam-run-usr-target.drv
  /nix/store/5igdbw6vr0maqk94yjnxm22hwhqbnfyy-steam-run-fhs.drv
  /nix/store/bbpka1d6zxwl3jjs5nd867s5gdinzmmh-XIVLauncher-1.0.3-dependencies-source.drv
  /nix/store/kqkdd60szibkh56q7ivqlwsd5j5jr65q-XIVLauncher-1.0.3-nuget-source.drv
  /nix/store/qqlc5xvnrng9yfgay5rcrkinr5453g7j-dotnet-configure-hook.drv
  /nix/store/rv8yazhwjg9inpj9is3m0b2l35hwdksv-steam-run-bwrap.drv
  /nix/store/sf6lp9xsc2iaby1x45xakj9ai7wcv5bm-steam-run.drv
  /nix/store/jkhf2j03lign5xr29rmyzg7pnr52964n-XIVLauncher-1.0.3.drv
building '/nix/store/p7mb65kxz97s88a8jg9iiqaq158hsc8v-steam-run-usr-target.drv'...
building '/nix/store/bbpka1d6zxwl3jjs5nd867s5gdinzmmh-XIVLauncher-1.0.3-dependencies-source.drv'...
building '/nix/store/nsc0vkayka73cqw123wzblp0r9h9b8zl-libva-minimal-1.8.3.drv'...
building '/nix/store/b6695g5f13gp1yfp6c16fyfdg4xadpz5-libIDL-0.8.14.drv'...
warning: collision between `/nix/store/fykfx8rhs51lr4xp4irj7ygbyx5hd16b-glibc-multi-2.37-8-bin/bin/ldconfig' and `/nix/store/j2cb1f5f7gx98msfali98zqgg6dgk6qs-ldconfig/bin/ldconfig'
warning: collision between `/nix/store/wgxab548i7qrww1s4zwkhd1mi9ai91c1-glibc-multi-2.37-8/lib/locale/locale-archive' and `/nix/store/073qd3m5hbvrcvs3g6b5w14lwkxk3m9f-glibc-locales-2.37-8/lib/locale/locale-archive'
unpacking sources
unpacking source archive /nix/store/rnjfs2snrhqifr5z2337qzjh021x68sv-source
source root is source
unpacking sources
unpacking source archive /nix/store/ykxma695alyk47pywcjvsjl0s32ddiz1-libIDL-0.8.14.tar.bz2
patching sources
autoreconfPhase
/nix/store/2s0i8w7717g97wmj0r3rhdlhlwac0hj8-stdenv-linux/setup: line 1560:     7 Segmentation fault      (core dumped) nuget init "/nix/store/lks8smldv26i9macaj0v98bmw1d6ayjc-XIVLauncher-1.0.3-nuget-deps" "$out/lib"
error: builder for '/nix/store/bbpka1d6zxwl3jjs5nd867s5gdinzmmh-XIVLauncher-1.0.3-dependencies-source.drv' failed with exit code 139;
       last 1 log lines:
       > /nix/store/2s0i8w7717g97wmj0r3rhdlhlwac0hj8-stdenv-linux/setup: line 1560:     7 Segmentation fault      (core dumped) nuget init "/nix/store/lks8smldv26i9macaj0v98bmw1d6ayjc-XIVLauncher-1.0.3-nuget-deps" "$out/lib"
       For full logs, run 'nix log /nix/store/bbpka1d6zxwl3jjs5nd867s5gdinzmmh-XIVLauncher-1.0.3-dependencies-source.drv'.
error: 1 dependencies of derivation '/nix/store/kqkdd60szibkh56q7ivqlwsd5j5jr65q-XIVLauncher-1.0.3-nuget-source.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qqlc5xvnrng9yfgay5rcrkinr5453g7j-dotnet-configure-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jkhf2j03lign5xr29rmyzg7pnr52964n-XIVLauncher-1.0.3.drv' failed to build
```
