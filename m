From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcp: 4.4.2 -> 4.4.2-P1
Date: Thu, 10 Jun 2021 22:10:05 +0000
Message-ID: <126521.c859112964@nixpkgs.nixlore.dev>
In-Reply-To: <126521@nixpkgs.nixlore.dev>
References: <126521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126521#issuecomment-859112964
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126521` at efc86b71 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- googleearth-pro

  506 packages skipped due to time constraints:

- Sylk
- adapta-gtk-theme
- almanah
- altair
- anki-bin
- apostrophe
- appgate-sdp
- appimage-run
- apple-music-electron
- arc-theme
- ...

  1 package built successfully:

- dhcp

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/file' doesn't match anything in file 'configure'
Near pkgs/tools/networking/dhcp/default.nix:77:0:
```
   |
77 |     description = "Dynamic Host Configuration Protocol (DHCP) tools";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/dhcp/default.nix:76:3:
```
   |
76 |   meta = with lib; {
   |   ^
```
