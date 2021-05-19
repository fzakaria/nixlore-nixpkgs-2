From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cava: 0.7.3 -> 0.7.4
Date: Wed, 19 May 2021 03:39:05 +0000
Message-ID: <123616.c843721488@nixpkgs.nixlore.dev>
In-Reply-To: <123616@nixpkgs.nixlore.dev>
References: <123616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123616#issuecomment-843721488
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123616` at 4fdd4ecd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- cava
- tests.trivial

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/share/consolefonts' doesn't match anything in file 'configure.ac'
Near pkgs/applications/audio/cava/default.nix:32:0:
```
   |
32 |     description = "Console-based Audio Visualizer for Alsa";
   | ^
```
