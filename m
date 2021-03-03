From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 1.9.3 -> 1.9.5
Date: Wed, 03 Mar 2021 17:42:02 +0000
Message-ID: <115002.c789926234@nixpkgs.nixlore.dev>
In-Reply-To: <115002@nixpkgs.nixlore.dev>
References: <115002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115002#issuecomment-789926234
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115002` at 2fc8948c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kea <https://gist.github.com/fe5ee4856afc3594a8ab8c87a07521e3>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/kea/default.nix:22:15:
```
   |
22 |   patches = [ ./dont-create-var.patch ];
   |               ^
```
