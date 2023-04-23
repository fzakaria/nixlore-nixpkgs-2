From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-jellyfin: 1.0.2 -> 1.0.4
Date: Sun, 23 Apr 2023 18:51:58 +0000
Message-ID: <227234.rc1174627215@nixpkgs.nixlore.dev>
In-Reply-To: <227234.patch.3348bc45086f@nixpkgs.nixlore.dev>
References: <227234@nixpkgs.nixlore.dev> <227234.patch.3348bc45086f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227234#discussion_r1174627215
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
> @@ -2,12 +2,12 @@
> [...]
> -  version = "1.0.2";
> +  version = "1.0.4";
>  
>    src = python3Packages.fetchPypi {
>      inherit version;
>      pname = "Mopidy-Jellyfin";
> -    sha256 = "0j7v5xx3c401r5dw1sqm1n2263chjga1d3ml85rg79hjhhhacy75";
> +    sha256 = "ny0u6HdOlZCsmIzZuQ1rql+bvHU3xkh8IdwhJVHNH9c=";

Was there a reason to remove the `sha256-` part of the SRI hash? I'm surprised putting just the base64 part works tbh
