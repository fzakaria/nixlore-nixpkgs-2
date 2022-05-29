From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] Cura 5.0
Date: Sun, 29 May 2022 10:11:49 +0000
Message-ID: <175191.rc884245808@nixpkgs.nixlore.dev>
In-Reply-To: <175191.patch.4e7b0c3283aa@nixpkgs.nixlore.dev>
References: <175191@nixpkgs.nixlore.dev> <175191.patch.4e7b0c3283aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175191#discussion_r884245808
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
> @@ -1,18 +1,38 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "Ultimaker";
>      repo = "CuraEngine";
> -    rev = version;
> -    sha256 = "sha256-dx0Q6cuA66lG4nwR7quW5Tvs9sdxjdV4gtpxXirI4nY=";
> +    # TODO: Switch back to `rev = version;` on the next release that has this fix:
> +    #       https://github.com/Ultimaker/CuraEngine/commit/bb9ad578abc949c474db7a0677a355ad379ae585#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aL262
> +    #       for https://github.com/Ultimaker/CuraEngine/issues/1650

> We're in the process of switching to Conan as our dependency manager.

I guess this means we'll have to build Cura using Conan at some point in the future?
