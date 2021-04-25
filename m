From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplescreenrecorder: 0.3.11 -> 0.4.3
Date: Sun, 25 Apr 2021 19:38:40 +0000
Message-ID: <120623.c826378398@nixpkgs.nixlore.dev>
In-Reply-To: <120623@nixpkgs.nixlore.dev>
References: <120623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120623#issuecomment-826378398
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120623` at ddbd4d47 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- simplescreenrecorder

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/simplescreenrecorder/default.nix:18:15:
```
   |
18 |   patches = [ ./fix-paths.patch ];
   |               ^
```
