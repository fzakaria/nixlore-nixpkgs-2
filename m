From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika-backup: 0.2.3 -> 0.3.0
Date: Sun, 16 May 2021 09:45:48 +0000
Message-ID: <123214.c841793359@nixpkgs.nixlore.dev>
In-Reply-To: <123214@nixpkgs.nixlore.dev>
References: <123214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123214#issuecomment-841793359
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123214` at d460acab run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pika-backup

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/backup/pika-backup/default.nix:39:5:
```
   |
39 |     (substituteAll {
   |     ^
```
