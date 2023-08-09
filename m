From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-contrib: switch source to new separate repo
Date: Wed, 09 Aug 2023 18:09:35 +0000
Message-ID: <247578.rc1288999844@nixpkgs.nixlore.dev>
In-Reply-To: <247578.patch.ec22277ca6b5@nixpkgs.nixlore.dev>
References: <247578@nixpkgs.nixlore.dev> <247578.patch.ec22277ca6b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247578#discussion_r1288999844
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/contrib.nix b/pkgs/applications/window-managers/sway/contrib.nix
> @@ -58,21 +66,20 @@ grimshot = stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A helper for screenshots within sway";
> -    homepage = "https://github.com/swaywm/sway/tree/master/contrib";
> +    homepage = "https://github.com/OctopusET/sway-contrib";

Could theoretically be inherited from `src.meta` but it seems like this might not be preferred anymore.
