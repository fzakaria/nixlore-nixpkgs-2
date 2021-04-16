From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srt-live-server: init at 1.4.8
Date: Fri, 16 Apr 2021 12:18:46 +0000
Message-ID: <119606.c821134643@nixpkgs.nixlore.dev>
In-Reply-To: <119606@nixpkgs.nixlore.dev>
References: <119606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119606#issuecomment-821134643
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119606` at 0b018e65 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- srt-live-server

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/srt-live-server/default.nix:19:15:
```
   |
19 |   patches = [ ./fix-insecure-printfs.patch ];
   |               ^
```
