From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWow64Packages.unstable: 8.10 -> 8.12
Date: Sat, 08 Jul 2023 09:36:32 +0000
Message-ID: <242157.rc1257195937@nixpkgs.nixlore.dev>
In-Reply-To: <242157.patch.db2439e2ff5d@nixpkgs.nixlore.dev>
References: <242157@nixpkgs.nixlore.dev> <242157.patch.db2439e2ff5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242157#discussion_r1257195937
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine/sources.nix b/pkgs/applications/emulators/wine/sources.nix
> @@ -117,7 +117,7 @@ in rec {
>    staging = fetchFromGitHub rec {
>      # https://github.com/wine-staging/wine-staging/releases
>      inherit (unstable) version;
> -    hash = "sha256-4EHzverfPu4PoRvbeH/iaGqNoXk6XgneDpKOuMf9P1g=";
> +    hash = "";

Need to wait for staging to also release 8.12.
