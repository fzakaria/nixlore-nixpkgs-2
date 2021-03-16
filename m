From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 02:28:03 +0000
Message-ID: <116493.c799894992@nixpkgs.nixlore.dev>
In-Reply-To: <116493@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#issuecomment-799894992
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116493` at 581b7e5a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- kodiPackages.inputstream-adaptive <https://gist.github.com/06cb45a20e160a0919cea3ee24185068>
- kodiPackages.joystick <https://gist.github.com/666cdecf29945e8530a7c1bf240a3e5e>
- kodiPackages.pvr-hdhomerun <https://gist.github.com/fceef25633b034796dd291bca64e172d>
- kodiPackages.pvr-hts <https://gist.github.com/108bfd8415c0d89991939b4641606063>
- kodiPackages.pvr-iptvsimple <https://gist.github.com/23c421845faadeae44fb32bd487ea442>
- kodiPackages.steam-controller <https://gist.github.com/ad784126f428feb9aff6d5444ef76777>
- kodiPackages.svtplay <https://gist.github.com/27893cdbf9498c55078e3bd34196ff90>
- kodiPackages.vfs-libarchive <https://gist.github.com/bcb7fd38c8d7f185cbef6ea473d11b1a>
- kodiPackages.vfs-sftp <https://gist.github.com/7cb607a25c6aea96a333f5277abd504d>

--------

Result of `nixpkgs-review pr 116493` at 581b7e5a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built successfully:

- kodiPackages.certifi <https://gist.github.com/a597b6c898a5d93ee738d38dbf91dc98>
- kodiPackages.chardet <https://gist.github.com/88e75587ee2d5f4a40913a6fc3ca3abf>
- kodiPackages.idna <https://gist.github.com/2011cdaf53e7a8f0f16ad7808b48c4f8>
- kodiPackages.inputstream-adaptive <https://gist.github.com/39be036e9fb491f0845c6afd7ef8b542>
- kodiPackages.inputstreamhelper <https://gist.github.com/c4b91dd2f54464b9ec71567cd61960e6>
- kodiPackages.joystick <https://gist.github.com/f01be2332194ff32cb6afdb58be2d998>
- kodiPackages.kodi-platform <https://gist.github.com/718a6087f831db1dd5d17829689a444b>
- kodiPackages.myconnpy <https://gist.github.com/9a36e1c8297703023bbb950bd4d3a1a1>
- kodiPackages.netflix <https://gist.github.com/b8f0acdd189ba218fbef5b1841fa44a4>
- kodiPackages.pvr-hdhomerun <https://gist.github.com/afd7eec3e76c9837101b1ac19b77284f>
- kodiPackages.pvr-hts <https://gist.github.com/8a6c9c9022228b8465d25f82c697a96b>
- kodiPackages.pvr-iptvsimple <https://gist.github.com/06aeb3d192069c8f331bf4d81beab40b>
- kodiPackages.requests <https://gist.github.com/c36f7a0cba834ae29dd63876e58c9bef>
- kodiPackages.signals <https://gist.github.com/7f20263776eba9ed5d4da7f321b7ba61>
- kodiPackages.steam-controller <https://gist.github.com/8fdedee9bad079089f83d4e6d9a81db6>
- kodiPackages.svtplay <https://gist.github.com/34b0e8bb33bfcac21a0f711cb2a8fa55>
- kodiPackages.urllib3 <https://gist.github.com/17b0f418554b0a591fe74666fcde6749>
- kodiPackages.vfs-libarchive <https://gist.github.com/4b3753f5380204f85710d02e57e85940>
- kodiPackages.vfs-sftp <https://gist.github.com/81d251b5b551ef6d0bc9ba155c241040>

  4 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/applications/video/kodi-packages/kodi-platform/default.nix:14:3:
```
   |
14 |   buildInputs = [ kodi libcec_platform tinyxml ];
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/video/kodi-packages/kodi-platform/default.nix:14:3:
```
   |
14 |   buildInputs = [ kodi libcec_platform tinyxml ];
   |   ^
```
- warning: unused-argument

Unused argument: `python3Packages`.
Near pkgs/applications/video/kodi-packages/netflix/default.nix:1:89:
```
  |
1 | { lib, buildKodiAddon, fetchFromGitHub, signals, inputstreamhelper, requests, myconnpy, python3Packages, toKodiAddon }:
  |                                                                                         ^
```
- warning: unused-argument

Unused argument: `toKodiAddon`.
Near pkgs/applications/video/kodi-packages/netflix/default.nix:1:106:
```
  |
1 | { lib, buildKodiAddon, fetchFromGitHub, signals, inputstreamhelper, requests, myconnpy, python3Packages, toKodiAddon }:
  |                                                                                                          ^
```
