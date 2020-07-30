From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] libminc: 2.4.03 -> unstable-2020-07-17
Date: Thu, 30 Jul 2020 16:46:00 +0000
Message-ID: <93675.c666517636@nixpkgs.nixlore.dev>
In-Reply-To: <93675@nixpkgs.nixlore.dev>
References: <93675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93675#issuecomment-666517636
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting some weird `resource temporarily unavailable` test failures on nix.ci but `nixpkgs-review pr` succeeds locally; probably some OfBorg resource limit?

```
36/50 Test #45: minc2-slice-test .................***Failed    0.02 sec
/build/source/libsrc/netcdf_convenience.c:573 (from miopen): Unable to open file '/build/source/build/testdir/3D_minc2_int.mnc'
/build/source/build/testdir/3D_minc2_int.mnc: Resource temporarily unavailable
/build/source/libsrc2/volume.c:1390 (from miopen): Unable to open file '/build/source/build/testdir/3D_minc2_int.mnc'
can't open /build/source/build/testdir/3D_minc2_int.mnc, error -1
```
