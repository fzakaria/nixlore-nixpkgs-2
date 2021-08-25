From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: fix gtk file dialog
Date: Wed, 25 Aug 2021 02:11:08 +0000
Message-ID: <135451.c905113446@nixpkgs.nixlore.dev>
In-Reply-To: <135451@nixpkgs.nixlore.dev>
References: <135451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135451#issuecomment-905113446
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135451` at 79bab74f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bitwig-studio (bitwig-studio4)

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/bitwig-studio' doesn't match anything in file 'usr/share/applications/com.bitwig.BitwigStudio.desktop'
Near pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix:69:0:
```
   |
69 |     description = "A digital audio workstation";
   | ^
```
