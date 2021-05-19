From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: 1.0 -> unstable-2021-05-20
Date: Wed, 19 May 2021 22:57:24 +0000
Message-ID: <123703.rc635636386@nixpkgs.nixlore.dev>
In-Reply-To: <123703.patch.5c747647aace@nixpkgs.nixlore.dev>
References: <123703@nixpkgs.nixlore.dev> <123703.patch.5c747647aace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123703#discussion_r635636386
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -24,13 +20,13 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Desktop notifications, the UNIX way";
>      longDescription = ''
> -    tiramisu is a notification daemon based on dunst that outputs notifications
> -    to STDOUT in order to allow the user to process notifications any way they
> -    prefer.
> +      tiramisu is a notification daemon based on dunst that outputs notifications

I'm not sure if nixpkgs has style recommendations on the line lengths, but I'll add that the lines here are now longer than 80 characters long.
