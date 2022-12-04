From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump minver.nix to 2.8
Date: Sun, 04 Dec 2022 06:07:05 +0000
Message-ID: <203361.rc1038914295@nixpkgs.nixlore.dev>
In-Reply-To: <203361.r1203604876@nixpkgs.nixlore.dev>
References: <203361@nixpkgs.nixlore.dev> <203361.r1203604876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203361#discussion_r1038914295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -234,7 +234,7 @@ let
>             else { error = "Not a .git directory: " + toString path; };
>      in readCommitFromFile "HEAD";
>  
> -  pathHasContext = builtins.hasContext or (lib.hasPrefix storeDir);
> +  pathHasContext = builtins.hasContext;

I would say we should deprecated/rename this to just hasContext.
