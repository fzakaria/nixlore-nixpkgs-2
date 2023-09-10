From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: unstable-2023-06-03 -> 0.0.4
Date: Sun, 10 Sep 2023 17:28:50 +0000
Message-ID: <254311.rc1320832946@nixpkgs.nixlore.dev>
In-Reply-To: <254311.rc1320734998@nixpkgs.nixlore.dev>
References: <254311@nixpkgs.nixlore.dev> <254311.rc1320734998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254311#discussion_r1320832946
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/blisp/default.nix b/pkgs/development/embedded/blisp/default.nix
> @@ -5,17 +5,22 @@
> [...]
>  , pkg-config
> +, testers
>  , IOKit
> +, blisp
>  }:
>  
> +let
> +  version = "0.0.4";

Thank you.
IIUC, this way we also don't break the override functionality.
