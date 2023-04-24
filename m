From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graph-easy: change pname to graph-easy
Date: Mon, 24 Apr 2023 17:07:47 +0000
Message-ID: <227938.rc1175571207@nixpkgs.nixlore.dev>
In-Reply-To: <227938.patch.cc782a953dc2@nixpkgs.nixlore.dev>
References: <227938@nixpkgs.nixlore.dev> <227938.patch.cc782a953dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227938#discussion_r1175571207
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graph-easy/default.nix b/pkgs/tools/graphics/graph-easy/default.nix
> @@ -1,7 +1,7 @@
>  { lib, perlPackages, fetchurl }:
>  
>  perlPackages.buildPerlPackage {
> -  pname = "Graph-Easy";
> +  pname = "graph-easy";

```suggestion
  pname = "Graph-Easy";
```

This seems to be their self-spelling and in line with other perl packages.
