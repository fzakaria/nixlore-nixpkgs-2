From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update liblinphone and dependencies
Date: Thu, 18 Mar 2021 21:25:29 +0000
Message-ID: <116768.c802311783@nixpkgs.nixlore.dev>
In-Reply-To: <116768@nixpkgs.nixlore.dev>
References: <116768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116768#issuecomment-802311783
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116768` at 5c1e77bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build (new failures):

- belle-sip <https://gist.github.com/a362535e4b174d4bfb68112503a49fcd>
- lime <https://gist.github.com/15bf2ca9b297e8357887e146076fff7d>

  2 packages skipped due to time constraints:

- liblinphone
- linphone

  10 packages built successfully:

- bctoolbox <https://gist.github.com/cd17f9ab1f06eb8c10b94f70eaa7edb8>
- belcard <https://gist.github.com/57d47974a8a56037bb78e17b2d45031f>
- belr <https://gist.github.com/1913bf7a35f10430c3e42e993a222cf9>
- bzrtp <https://gist.github.com/ac9848a747a6b13907b4676ba187da27>
- mediastreamer <https://gist.github.com/92400e29663a0ff4683ca6e50bc0da7c>
- mediastreamer-openh264 <https://gist.github.com/e902beeeef5af30239fba49552706df8>
- msilbc <https://gist.github.com/3dbb7e03393dec5cb5372474a1a259f7>
- ortp <https://gist.github.com/621e068444c98c5829c15630ade8ddf1>
- soci <https://gist.github.com/3135f80224d465bf4d192a679d142bb9>
- trx <https://gist.github.com/f73e2b00f17c8f3c5161933461216dba>

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/lime/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/mediastreamer/default.nix:105:5:
```
    |
105 |     license = licenses.gpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/mediastreamer/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
--------

Result of `nixpkgs-review pr 116768` at 5c1e77bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- bctoolbox <https://gist.github.com/b960940d54fd91c1eb798f420cab5789>
- belcard <https://gist.github.com/4a93238abd1a6246370db686828110e1>
- belle-sip <https://gist.github.com/a92775994418d99c75ca025ef582885c>
- belr <https://gist.github.com/2c663007dcc60c9d507371b7a52909b4>
- bzrtp <https://gist.github.com/8a390bb265b91739d037efb180e51094>
- liblinphone <https://gist.github.com/25e7ef73369f5dc27a27c878d20f2608>
- lime <https://gist.github.com/159c38a005036d855376c59102c3d902>
- linphone <https://gist.github.com/f4da9bce838d5d16fd17a2eb815a94cf>
- mediastreamer <https://gist.github.com/9df478e3fb32a9afc52133544b4b1ba1>
- mediastreamer-openh264 <https://gist.github.com/a9baf554200bf6a08bf04146b2975475>
- msilbc <https://gist.github.com/e4f9e2ab59218dc474cf69daf38acc9c>
- ortp <https://gist.github.com/580ba276a49ae8dd483d7dd38249e005>
- soci <https://gist.github.com/da8f1b4616b0be030cc00aa2c8f93da4>
- trx <https://gist.github.com/8fb27c9e72960533b4b58e7fcf170a20>

  6 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/lime/default.nix:32:5:
```
   |
32 |     license = licenses.gpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/mediastreamer/default.nix:105:5:
```
    |
105 |     license = licenses.gpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/mediastreamer/default.nix:7:3:
```
  |
7 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/libraries/liblinphone/default.nix:13:3:
```
   |
13 | , fetchurl
   |   ^
```
- warning: unused-argument

Unused argument: `git`.
Near pkgs/development/libraries/liblinphone/default.nix:16:3:
```
   |
16 | , git
   |   ^
```
- warning: unused-argument

Unused argument: `mediastreamer-openh264`.
Near pkgs/development/libraries/liblinphone/default.nix:33:3:
```
   |
33 | , mediastreamer-openh264
   |   ^
```
