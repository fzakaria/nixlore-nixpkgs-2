From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 1.9.7 -> 1.9.8
Date: Mon, 31 May 2021 22:29:58 +0000
Message-ID: <125131.c851704325@nixpkgs.nixlore.dev>
In-Reply-To: <125131@nixpkgs.nixlore.dev>
References: <125131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125131#issuecomment-851704325
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125131` at 82bc990c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kea

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/networking/kea/default.nix:22:15:
```
   |
22 |   patches = [ ./dont-create-var.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 125131` at 82bc990c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kea
