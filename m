From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pika-backup: 0.3.1 -> 0.3.2
Date: Sat, 29 May 2021 14:28:10 +0000
Message-ID: <124874.c850842475@nixpkgs.nixlore.dev>
In-Reply-To: <124874@nixpkgs.nixlore.dev>
References: <124874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124874#issuecomment-850842475
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124874` at 52c24e9f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
