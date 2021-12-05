From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Endless sky: 0.9.12 -> 0.9.14
Date: Sun, 05 Dec 2021 00:51:07 +0000
Message-ID: <145044.rc762495506@nixpkgs.nixlore.dev>
In-Reply-To: <145044.patch.77db4fdd95e4@nixpkgs.nixlore.dev>
References: <145044@nixpkgs.nixlore.dev> <145044.patch.77db4fdd95e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145044#discussion_r762495506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endless-sky/default.nix b/pkgs/games/endless-sky/default.nix
> @@ -4,24 +4,23 @@
> [...]
>      repo = "endless-sky";
>      rev = "v${version}";
> -    sha256 = "1hly68ljm7yv01jfxyr7g6jivhj0igg6xx7vi92zqymick0hlh7a";
> +    sha256 = "sha256-Vcck+zGcv39DXyhZF2DLUrXq3gDwkgL0NtPT5rVOpHs=";
>    };
>  
>    patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
