From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmsx: 16.0 -> 17.0
Date: Wed, 04 Aug 2021 14:57:13 +0000
Message-ID: <132280.rc682697459@nixpkgs.nixlore.dev>
In-Reply-To: <132280.patch.35a3cbc754eb@nixpkgs.nixlore.dev>
References: <132280@nixpkgs.nixlore.dev> <132280.patch.35a3cbc754eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132280#discussion_r682697459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/openmsx/default.nix b/pkgs/misc/emulators/openmsx/default.nix
> @@ -1,48 +1,75 @@
> [...]
> +    sha256 = "sha256-9PdUNahJZ2O6ASkzLW/uudP3hiIzTDpxzFy6Pjb8JiU=";
>      fetchSubmodules = true;
>    };
>  
> -  nativeBuildInputs = [ pkg-config python ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    python

can we use python3?
