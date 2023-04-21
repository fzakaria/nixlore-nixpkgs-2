From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: 2.4.2 -> 2.5.0a
Date: Fri, 21 Apr 2023 12:56:45 +0000
Message-ID: <227249.c1517796880@nixpkgs.nixlore.dev>
In-Reply-To: <227249@nixpkgs.nixlore.dev>
References: <227249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227249#issuecomment-1517796880
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will want to keep this as draft until a non-alpha release is pushed. `qmplay2` failure I think comes from the alpha-level of the release.
```
/build/source/src/modules/Chiptune/SIDPlay.cpp:223:72: error: user-defined literal in preprocessor expression
  223 | #if ((LIBSIDPLAYFP_VERSION_MAJ << 16 | LIBSIDPLAYFP_VERSION_MIN << 8 | LIBSIDPLAYFP_VERSION_LEV) > 0x010800)
      |                                                                        ^~~~~~~~~~~~~~~~~~~~~~~~
```
```c
#define LIBSIDPLAYFP_VERSION_MAJ 2
#define LIBSIDPLAYFP_VERSION_MIN 5
#define LIBSIDPLAYFP_VERSION_LEV 0a
```
