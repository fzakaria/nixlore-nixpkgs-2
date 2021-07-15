From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwig-studio4: add version 4
Date: Thu, 15 Jul 2021 11:21:39 +0000
Message-ID: <130262.c880614645@nixpkgs.nixlore.dev>
In-Reply-To: <130262@nixpkgs.nixlore.dev>
References: <130262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130262#issuecomment-880614645
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130262` at 4d21d1ac run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bitwig-studio (bitwig-studio4)

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/bitwig-studio' doesn't match anything in file 'usr/share/applications/com.bitwig.BitwigStudio.desktop'
Near pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix:70:0:
```
   |
70 |     description = "A digital audio workstation";
   | ^
```
