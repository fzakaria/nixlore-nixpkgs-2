From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_polkit:_0.119_=E2=86=92_0.120?=
Date: Sat, 30 Oct 2021 19:43:51 +0000
Message-ID: <143834.rc739690927@nixpkgs.nixlore.dev>
In-Reply-To: <143834.patch.527b98a125d3@nixpkgs.nixlore.dev>
References: <143834@nixpkgs.nixlore.dev> <143834.patch.527b98a125d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143834#discussion_r739690927
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -12,19 +33,23 @@
>  }:
>  
>  let
> -
> +  boolToString = b: if b then "true" else "false";

Is it possible to use [`lib.boolToString`](https://github.com/NixOS/nixpkgs/blob/c9b7cc79e6ce6b38debb28ab0d06051a4fb5b336/lib/trivial.nix#L106-L114) instead?
