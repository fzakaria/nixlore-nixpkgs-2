From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Fri, 07 Aug 2020 22:20:38 +0000
Message-ID: <94891.rc467310429@nixpkgs.nixlore.dev>
In-Reply-To: <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev> <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#discussion_r467310429
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/dconf2nix/default.nix b/pkgs/development/tools/haskell/dconf2nix/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +}:
> +mkDerivation rec {
> +  pname   = "dconf2nix";
> +  version = "0.0.5";
> +  src = builtins.fetchTarball {
> +    url    = "https://github.com/gvolpe/dconf2nix/archive/v${version}.tar.gz";
> +    sha256 = "0immbx4bgfq3xmbbrpw441nx0sdpm4cp64s7qbvcbvllp4gbivpg";
> +  };

```suggestion
  };

```
