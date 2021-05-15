From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview: fix build error
Date: Sat, 15 May 2021 23:04:30 +0000
Message-ID: <123170.c841737101@nixpkgs.nixlore.dev>
In-Reply-To: <123170@nixpkgs.nixlore.dev>
References: <123170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123170#issuecomment-841737101
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123170` at b4052211 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pulseview

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/science/electronics/pulseview/default.nix:23:15:
```
   |
23 |   patches = [ ./fix-broken-build-due-to-C++-template-behind-C-linkage.patch ];
   |               ^
```
