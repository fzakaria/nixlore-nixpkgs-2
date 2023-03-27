From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ffmpeg 5.1.2
Date: Mon, 27 Mar 2023 22:36:56 +0000
Message-ID: <223454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223454
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build ffmpeg

### Build log

```
--- ./tests/ref/fate/filter-lavd-scalenorm      1970-01-01 00:00:01.000000000 +0000
+++ tests/data/fate/filter-lavd-scalenorm       2023-03-27 22:33:41.345029897 +0000
@@ -1,15 +0,0 @@
-#tb 0: 1/5
-#media_type 0: video
-#codec_id 0: rawvideo
-#dimensions 0: 128x96
-#sar 0: 1/1
-0,          0,          0,        1,    18432, 0xac484db5
-0,          1,          1,        1,    18432, 0x94734db6
-0,          2,          2,        1,    18432, 0x3fac4db3
-0,          3,          3,        1,    18432, 0x37a94dcd
-0,          4,          4,        1,    18432, 0x2b3e4dbb
-0,          5,          5,        1,    18432, 0xd23a67bf
-0,          6,          6,        1,    18432, 0x898368e1
-0,          7,          7,        1,    18432, 0x79466438
-0,          8,          8,        1,    18432, 0x458c5d95
-0,          9,          9,        1,    18432, 0x9d9a56ee
TEST    swr-resample-dblp-48000-8000
TEST    swr-resample-dblp-48000-44100
TEST    swr-resample-dblp-48000-96000
TEST    swr-resample-dblp-96000-2626
TEST    swr-resample-dblp-96000-8000
Test filter-lavd-scalenorm failed. Look at tests/data/fate/filter-lavd-scalenorm.err for details.
TEST    swr-resample-dblp-96000-44100
make: *** [tests/Makefile:304: fate-filter-lavd-scalenorm] Error 1
make: *** Waiting for unfinished jobs....
```

### Notify maintainers

@Atemu 

### Metadata

nixpkgs: a0be54df4cd0992896d34ff12264a1c9faff7dc5

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/xb6xzgcc0dc66zbml9lqs4psmmlr9dr0-nixpkgs-src`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223454
