From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unixODBCDrivers.msodbcsql18: init at 18.1.1.1
Date: Thu, 28 Sep 2023 08:56:53 +0000
Message-ID: <197607.rc1339773090@nixpkgs.nixlore.dev>
In-Reply-To: <197607.rc1338791102@nixpkgs.nixlore.dev>
References: <197607@nixpkgs.nixlore.dev> <197607.rc1338791102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197607#discussion_r1339773090
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -181,6 +181,104 @@
>      };
>    };
>  
> +  msodbcsql18 = stdenv.mkDerivation rec {

> I've done this but note that `nix-update` is unlikely to work here. The URLs for macOS include a content hash and will therefore change completely.
> 
> `msodbcsql17` should probably change too, but as I don't use it, I don't really want to touch it.

Not sure what do you mean by "_a content hash_", but I agree that updating all of the hashes at once is currently impossible for `nix-update`, hence this shouldn't be a consideration.
