From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giph: Init at 1.1.1
Date: Mon, 29 Mar 2021 20:43:51 +0000
Message-ID: <117960.c809700538@nixpkgs.nixlore.dev>
In-Reply-To: <117960@nixpkgs.nixlore.dev>
References: <117960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117960#issuecomment-809700538
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117960` at 72597be7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- giph

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '=(ffmpeg' doesn't match anything in file 'src/giph'
Near pkgs/applications/video/giph/default.nix:59:0:
```
   |
59 |     description = "Simple gif recorder";
   | ^
```
