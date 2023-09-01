From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 4.8.0 -> 5.15.0
Date: Fri, 01 Sep 2023 14:46:04 +0000
Message-ID: <252772.rc1313133968@nixpkgs.nixlore.dev>
In-Reply-To: <252772.patch.e23576ca09d2@nixpkgs.nixlore.dev>
References: <252772@nixpkgs.nixlore.dev> <252772.patch.e23576ca09d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252772#discussion_r1313133968
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gcs/default.nix b/pkgs/games/gcs/default.nix
> @@ -1,78 +1,65 @@
> [...]
> +  version = ver;
>  
> -    cp -r ${gcs} gcs
> -    cp -r ${appleStubs} apple_stubs
> -    cp -r ${toolkit} toolkit
> -    cp -r ${library} gcs_library
> +  src = gcs;
> +  nativeBuildInputs = [pkg-config];

```suggestion
  nativeBuildInputs = [ pkg-config ];

```
