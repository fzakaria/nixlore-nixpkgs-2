From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: symlink uppercase executable names to lowercase in postFixup
Date: Thu, 18 Mar 2021 22:44:04 +0000
Message-ID: <116783.rc597291238@nixpkgs.nixlore.dev>
In-Reply-To: <116783.rc597289196@nixpkgs.nixlore.dev>
References: <116783@nixpkgs.nixlore.dev> <116783.rc597289196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116783#discussion_r597291238
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -130,6 +130,8 @@ mkDerivation rec {
>  
>    postFixup = ''
>      mv $out/share/doc $out
> +    ln -s $out/bin/FreeCAD $out/bin/freecad
> +    ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd

Sure, this change can wait. Thanks for the review as always. :smile:
