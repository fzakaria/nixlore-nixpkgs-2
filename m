From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 18:22:20 +0000
Message-ID: <124299.rc639071210@nixpkgs.nixlore.dev>
In-Reply-To: <124299.patch.93f419b7a843@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev> <124299.patch.93f419b7a843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r639071210
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
> @@ -24,17 +25,25 @@ let
> [...]
>      repo = "QGIS";
>      rev = "final-${lib.replaceStrings [ "." ] [ "_" ] version}";
> -    sha256 = "1vnz5kiyjircmhn4vq3fa5j2kvkxpwcsry7jc6nxl0w0dqx1zay1";
> +    sha256 = "0yvb2w83dplh0my72xljglq9a4a7qkfliwslav26lw4yqxr8mr0p";
>    };
>  
> +  patches = [
> +    (fetchpatch {

do you mind commenting as why this is necessary?
