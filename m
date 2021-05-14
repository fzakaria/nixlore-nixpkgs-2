From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobfuse: 1.0.2 -> 1.3.7, separately build cpplite
Date: Fri, 14 May 2021 13:17:15 +0000
Message-ID: <122976.c841237875@nixpkgs.nixlore.dev>
In-Reply-To: <122976@nixpkgs.nixlore.dev>
References: <122976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122976#issuecomment-841237875
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122976` at 3716dce6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- blobfuse

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/filesystems/blobfuse/default.nix:20:17:
```
   |
20 |     patches = [ ./install-adls.patch ];
   |                 ^
```
