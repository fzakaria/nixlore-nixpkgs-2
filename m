From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monitor: 0.12.0 -> 0.13.0
Date: Thu, 17 Mar 2022 09:35:27 +0000
Message-ID: <164522.rc828922765@nixpkgs.nixlore.dev>
In-Reply-To: <164522.patch.6ea480daa5f8@nixpkgs.nixlore.dev>
References: <164522@nixpkgs.nixlore.dev> <164522.patch.6ea480daa5f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164522#discussion_r828922765
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/monitor/default.nix b/pkgs/applications/system/monitor/default.nix
> @@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/stsdc/monitor";
>      maintainers = with maintainers; [ xiorcale ] ++ teams.pantheon.members;
>      platforms = platforms.linux;
> -    license = licenses.gpl3;
> +    license = licenses.gpl3Plus;

where did you get the "plus" from? i only see GPLv3
