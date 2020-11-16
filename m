From: "poita66" <poita66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Mon, 16 Nov 2020 22:57:28 +0000
Message-ID: <103941.rc524710752@nixpkgs.nixlore.dev>
In-Reply-To: <103941.rc524682850@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev> <103941.rc524682850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#discussion_r524710752
X-GitHub-Login: poita66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
> @@ -1,26 +1,27 @@
> [...]
> +    rev = "4.8";
> +    sha256 = "060fqzspipm93ks0inrj7yrj5wmvkdfv8xaxrv22590yb9f95s9m";
>    };
>  
>    materials = fetchFromGitHub {
>      owner = "Ultimaker";
>      repo = "fdm_materials";
> -    rev = version;

Because the tag for release 4.8.0 is `4.8`. When they go back to using the release version as the tag (if they ever do), then this can be changed back.
