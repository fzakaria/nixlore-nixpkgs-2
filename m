From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Mon, 16 Oct 2023 18:01:28 +0000
Message-ID: <259634.rc1361074992@nixpkgs.nixlore.dev>
In-Reply-To: <259634.patch.ae102bbaac9c@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.patch.ae102bbaac9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1361074992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
> @@ -1,34 +1,51 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "owncloud-client";
> -  version = "4.2.0";
> +  version = "5.0.0";
>  
> -  libregraph = callPackage ./libre-graph-api-cpp-qt-client.nix { };
> +  # track src/libsync/CMakeLists.txt

Why are those libraries not available for other applications in top-level?
