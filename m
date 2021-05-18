From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldendict: use ffmpeg instead of ffmpeg_3
Date: Tue, 18 May 2021 16:28:47 +0000
Message-ID: <123527.c843326622@nixpkgs.nixlore.dev>
In-Reply-To: <123527@nixpkgs.nixlore.dev>
References: <123527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123527#issuecomment-843326622
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123527` at 55c19deb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- goldendict
- tests.trivial

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/goldendict/default.nix:23:5:
```
   |
23 |     ./0001-dont-check-for-updates.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/goldendict/default.nix:25:5:
```
   |
25 |     ./0001-dont-use-maclibs.patch
   |     ^
```
