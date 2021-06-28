From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] volk: 2.4.1 -> 2.5.0
Date: Mon, 28 Jun 2021 13:51:35 +0000
Message-ID: <128494.c869703213@nixpkgs.nixlore.dev>
In-Reply-To: <128494@nixpkgs.nixlore.dev>
References: <128494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128494#issuecomment-869703213
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128494` at 2b41f19f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages skipped due to time constraints:

- gnss-sdr
- gnuradio
- gnuradio3_7Minimal
- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.rds
- ...

  1 package built successfully:

- volk

  1 suggestion:

- warning: unused-argument

Unused argument: `cppunit`.
Near pkgs/development/libraries/volk/default.nix:5:3:
```
  |
5 | , cppunit
  |   ^
```
--------

Result of `nixpkgs-review pr 128494` at a54553ef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages skipped due to time constraints:

- gnss-sdr
- gnuradio
- gnuradio3_7Minimal
- gnuradio3_8
- gnuradio3_8Minimal
- gnuradio3_8Packages.ais
- gnuradio3_8Packages.gnuradio
- gnuradio3_8Packages.limesdr
- gnuradio3_8Packages.osmosdr
- gnuradio3_8Packages.rds
- ...

  1 package built successfully:

- volk
