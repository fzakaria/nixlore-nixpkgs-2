From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin bootstrap-tools bump LLVM to 11
Date: Fri, 30 Apr 2021 02:07:50 +0000
Message-ID: <121055.rc623537436@nixpkgs.nixlore.dev>
In-Reply-To: <121055@nixpkgs.nixlore.dev>
References: <121055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121055#discussion_r623537436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/darwin-stubs/default.nix b/pkgs/os-specific/darwin/darwin-stubs/default.nix
> @@ -2,12 +2,9 @@
> [...]
> -  version = "10.12";
> +  version = "10.13";
>  
> -  src = fetchurl {
> -    url = "https://github.com/NixOS/darwin-stubs/releases/download/v20201216/10.12.tar.gz";
> -    sha256 = "1fyd3xig7brkzlzp0ql7vyfj5sp8iy56kgp548mvicqdyw92adgm";
> -  };
> +  src = ~/src/darwin-stubs/stubs/10.13;

That won't work.
