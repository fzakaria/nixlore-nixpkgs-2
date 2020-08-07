From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Fri, 07 Aug 2020 22:21:08 +0000
Message-ID: <94891.rc467310565@nixpkgs.nixlore.dev>
In-Reply-To: <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev> <94891.patch.b987a31379e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#discussion_r467310565
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/dconf2nix/default.nix b/pkgs/development/tools/haskell/dconf2nix/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "0immbx4bgfq3xmbbrpw441nx0sdpm4cp64s7qbvcbvllp4gbivpg";
> +  };
> +  isLibrary    = true;
> +  isExecutable = true;
> +  libraryHaskellDepends = [
> +    base containers optparse-applicative parsec text
> +  ];
> +  executableHaskellDepends = [ base ];

```suggestion
  executableHaskellDepends = [ base ];

```
