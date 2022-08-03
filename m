From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bumblebee: mark broken
Date: Wed, 03 Aug 2022 21:15:22 +0000
Message-ID: <185045.rc937144768@nixpkgs.nixlore.dev>
In-Reply-To: <185045.patch.4d422b322635@nixpkgs.nixlore.dev>
References: <185045@nixpkgs.nixlore.dev> <185045.patch.4d422b322635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185045#discussion_r937144768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/bumblebee/default.nix b/pkgs/tools/X11/bumblebee/default.nix
> @@ -132,6 +132,7 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> +    broken = true; # At 03-08-2022

broken should be last in meta and please comment why it is marked broken
