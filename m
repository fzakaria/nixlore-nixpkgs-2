From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feedbackd: 0.0.1 -> 0.1.0
Date: Mon, 06 Mar 2023 12:30:20 +0000
Message-ID: <206634.rc1126350958@nixpkgs.nixlore.dev>
In-Reply-To: <206634.rc1051497267@nixpkgs.nixlore.dev>
References: <206634@nixpkgs.nixlore.dev> <206634.rc1051497267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206634#discussion_r1126350958
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -28,24 +30,23 @@ let
> [...]
> -  # Not an actual upstream project release,
> -  # only a Debian package release that is tagged in the upstream repo
> -  version = "0.0.1";
> +  version = "0.0.2";
>  
> -  outputs = [ "out" "dev" ]
> -    # remove if cross-compiling gobject-introspection works
> -    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];

Thanks!
