From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Fri, 06 Jan 2023 13:08:27 +0000
Message-ID: <209100.rc1063421741@nixpkgs.nixlore.dev>
In-Reply-To: <209100.rc1063415465@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev> <209100.rc1063415465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#discussion_r1063421741
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -282,24 +282,24 @@ in {
> [...]
> -  pypy37 = __splicedPackages.pypy39.override {
> -    self = __splicedPackages.pythonInterpreters.pypy37;
> -    pythonVersion = "3.7";
> -    sha256 = "sha256-cEJhY7GU7kYAmYbuptlCYJij/7VS2c29PfqmSkc3P0k=";
> +    sha256 = "sha256-TWdpv8pzc06GZv1wUDt86wam4lkRDmFzMbs4mcpOYFg=";
>    };
>  
> +  pypy37 = throw "pypy37 has been removed from nixpkgs since it is no longer supported upstream"; # Added 2023-01-04

No, because it is aliased to a bunch of different places (`pythonInterpreters.pypy37`, `pypy37` at least).
