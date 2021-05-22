From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xvidcore: 1.3.5 -> 1.3.7
Date: Sat, 22 May 2021 14:11:28 +0000
Message-ID: <124006.c846413936@nixpkgs.nixlore.dev>
In-Reply-To: <124006@nixpkgs.nixlore.dev>
References: <124006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124006#issuecomment-846413936
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124006` at 7ce2e858 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  223 packages marked as broken and skipped:

- airtame
- aldor
- attract-mode
- capture
- clickshare-csc1
- docear
- dr14_tmeter
- dvd-slideshow
- ffmpeg_2
- ffmpeg_2_8
- ...

  1328 packages skipped due to time constraints:

- DisnixWebService
- MIDIVisualizer
- acoustidFingerprinter
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aegisub
- agi
- ahoviewer
- alass
- alchemy
- ...

  1 package built successfully:

- xvidcore

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/xvidcore/default.nix:42:5:
```
   |
42 |     license     = licenses.gpl2;
   |     ^
```
