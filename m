From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: use buildFHSUserEnvBubblewrap
Date: Wed, 26 Apr 2023 20:19:48 +0000
Message-ID: <187344.rc1178355091@nixpkgs.nixlore.dev>
In-Reply-To: <187344.patch.5d2d3ce27960@nixpkgs.nixlore.dev>
References: <187344@nixpkgs.nixlore.dev> <187344.patch.5d2d3ce27960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187344#discussion_r1178355091
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9817,9 +9817,8 @@ with pkgs;
>    inherit (callPackage ../servers/plik { })
>      plik plikd;
>  
> -  plex = callPackage ../servers/plex {
> -    buildFHSUserEnv = buildFHSUserEnvBubblewrap;

@bachp Do you happen to recall why you said that this commit switched Plex to use Bubblewrap, when this line is evidence that it was using Bubblewrap before it?
