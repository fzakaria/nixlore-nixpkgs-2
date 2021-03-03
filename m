From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libosmpbf: remove
Date: Wed, 03 Mar 2021 17:23:46 +0000
Message-ID: <114997.rc586622761@nixpkgs.nixlore.dev>
In-Reply-To: <114997.patch.b92f9b713fc5@nixpkgs.nixlore.dev>
References: <114997@nixpkgs.nixlore.dev> <114997.patch.b92f9b713fc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114997#discussion_r586622761
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -340,6 +340,7 @@ mapAliases ({
>    liblapackWithoutAtlas = lapack-reference; # added 2018-11-05
>    liblastfm = libsForQt5.liblastfm; # added 2020-06-14
>    liblrdf = lrdf; # added 2018-04-25
> +  libosmpbf = throw ("libosmpbf has been removed because it is no longer required by osrm-backend");

```suggestion
  libosmpbf = throw "libosmpbf was removed because it is no longer required by osrm-backend";
```
