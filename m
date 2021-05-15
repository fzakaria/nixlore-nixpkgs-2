From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdr: 2.4.6 -> 2.4.7
Date: Sat, 15 May 2021 23:07:54 +0000
Message-ID: <123168.c841737436@nixpkgs.nixlore.dev>
In-Reply-To: <123168@nixpkgs.nixlore.dev>
References: <123168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123168#issuecomment-841737436
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123168` at d5d750fa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- vdrPlugins.markad
- vdrPlugins.xineliboutput

  9 packages built successfully:

- vdr
- vdrPlugins.epgsearch
- vdrPlugins.femon
- vdrPlugins.fritzbox
- vdrPlugins.skincurses
- vdrPlugins.text2skin
- vdrPlugins.vaapidevice
- vdrPlugins.vnsiserver
- wrapVdr

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/vdr/default.nix:54:5:
```
   |
54 |     license = licenses.gpl2;
   |     ^
```
