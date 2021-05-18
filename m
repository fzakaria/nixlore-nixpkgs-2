From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qstopmotion: use ffmpeg instead of ffmpeg_3
Date: Tue, 18 May 2021 10:17:06 +0000
Message-ID: <123477.c843046508@nixpkgs.nixlore.dev>
In-Reply-To: <123477@nixpkgs.nixlore.dev>
References: <123477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123477#issuecomment-843046508
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123477` at f70656b8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- qstopmotion
- tests.trivial

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/video/qstopmotion/default.nix:59:3:
```
   |
59 |   patchPhase = ''
   |   ^
```
