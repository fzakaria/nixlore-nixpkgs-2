From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylua: 0.14.3 -> 0.15.0
Date: Thu, 22 Sep 2022 02:12:01 +0000
Message-ID: <192279.rc977124503@nixpkgs.nixlore.dev>
In-Reply-To: <192279.patch.87c2eb253b27@nixpkgs.nixlore.dev>
References: <192279@nixpkgs.nixlore.dev> <192279.patch.87c2eb253b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192279#discussion_r977124503
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/stylua/default.nix b/pkgs/development/tools/stylua/default.nix
> @@ -1,34 +1,28 @@
> [...]
> -, lib
> +{ lib
>  , rustPlatform
> -, lua52Support ? true
> -, luauSupport ? false
> -, fetchpatch
> +, fetchFromGitHub
> +, features ? [ "lua54" "luau" ]

Guess we could just add a comment.
```suggestion
  # lua54 implies lua52/lua53
, features ? [ "lua54" "luau" ]
```
