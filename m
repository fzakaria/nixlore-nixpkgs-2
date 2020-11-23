From: "Ghostkeeper" <Ghostkeeper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Mon, 23 Nov 2020 10:30:47 +0000
Message-ID: <103941.rc528603937@nixpkgs.nixlore.dev>
In-Reply-To: <103941.rc524682850@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev> <103941.rc524682850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#discussion_r528603937
X-GitHub-Login: Ghostkeeper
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

I'm fixing the tag for 4.8.0. It should above all be consistent. Sorry about this.
