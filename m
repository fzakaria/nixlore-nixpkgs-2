From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Mon, 16 Oct 2023 18:02:43 +0000
Message-ID: <259634.rc1361076175@nixpkgs.nixlore.dev>
In-Reply-To: <259634.patch.d0b83ae0fa3b@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.patch.d0b83ae0fa3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1361076175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix b/pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
> @@ -19,17 +18,9 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = "${src.name}/client";
>  
> -  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +  nativeBuildInputs = [ cmake ];
>    buildInputs = [ qtbase ];
>  
> +  dontWrapQtApps = true;

If there is no wrapper, so we even need to set this?
