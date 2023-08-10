From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: add meta.mainProgram
Date: Thu, 10 Aug 2023 18:48:44 +0000
Message-ID: <248404.rc1290552001@nixpkgs.nixlore.dev>
In-Reply-To: <248404.patch.9bf32814e82e@nixpkgs.nixlore.dev>
References: <248404@nixpkgs.nixlore.dev> <248404.patch.9bf32814e82e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248404#discussion_r1290552001
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/snapper/default.nix b/pkgs/tools/misc/snapper/default.nix
> @@ -64,5 +64,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Only;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ markuskowa ];
> +    mainProgram = "snapper";

How about sorting it alphabetically?
