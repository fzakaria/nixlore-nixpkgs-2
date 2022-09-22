From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.symbolic: unstable-2021-10-16 -> 3.0.1
Date: Thu, 22 Sep 2022 22:16:04 +0000
Message-ID: <192239.rc978132493@nixpkgs.nixlore.dev>
In-Reply-To: <192239.patch.6c7d5e25b53d@nixpkgs.nixlore.dev>
References: <192239@nixpkgs.nixlore.dev> <192239.patch.6c7d5e25b53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192239#discussion_r978132493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/symbolic/default.nix b/pkgs/development/octave-modules/symbolic/default.nix
> @@ -1,27 +1,26 @@
> [...]
> +  ]);
>  
> -in buildOctavePackage rec {
> +in
> +buildOctavePackage rec {
>    pname = "symbolic";
> -  version = "unstable-2021-10-16";
> +  version = "v3.0.1";

```suggestion
  version = "3.0.1";
```
