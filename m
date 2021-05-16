From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-volumewin7mixer: v25 -> v26
Date: Sun, 16 May 2021 09:29:03 +0000
Message-ID: <123213.c841791804@nixpkgs.nixlore.dev>
In-Reply-To: <123213@nixpkgs.nixlore.dev>
References: <123213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123213#issuecomment-841791804
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123213` at 696ad0f0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- plasma-applet-volumewin7mixer

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/plasma-applet-volumewin7mixer/default.nix:14:15:
```
   |
14 |   patches = [ ./cmake.patch ];
   |               ^
```
