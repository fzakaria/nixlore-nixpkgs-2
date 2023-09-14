From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 4.8.0 -> 5.15.0
Date: Thu, 14 Sep 2023 11:15:22 +0000
Message-ID: <252772.rc1325794167@nixpkgs.nixlore.dev>
In-Reply-To: <252772.rc1317175085@nixpkgs.nixlore.dev>
References: <252772@nixpkgs.nixlore.dev> <252772.rc1317175085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252772#discussion_r1325794167
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gcs/default.nix b/pkgs/games/gcs/default.nix
> @@ -1,78 +1,75 @@
> [...]
> +, libjpeg_turbo
> +, gumbo
> +, mupdf
> +, fetchFromGitHub
>  }:
>  
>  let
> +  ver = "5.15.0";

Yes, remove this `ver`.

Usually the `let . . . in` is employed in order to avoid `rec`. But the expression is using `rec` already, making this `let` useless.
