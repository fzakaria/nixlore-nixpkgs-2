From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Fri, 06 Jan 2023 12:58:01 +0000
Message-ID: <209100.rc1063415465@nixpkgs.nixlore.dev>
In-Reply-To: <209100.patch.40db51d5631c@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev> <209100.patch.40db51d5631c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#discussion_r1063415465
X-GitHub-Login: SuperSandro2000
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

Can we move this easily to aliases.nix?
