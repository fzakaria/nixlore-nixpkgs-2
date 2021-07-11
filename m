From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 1.5.1 -> 1.6
Date: Sun, 11 Jul 2021 17:30:01 +0000
Message-ID: <129897.rc667512357@nixpkgs.nixlore.dev>
In-Reply-To: <129897.patch.2652e7194512@nixpkgs.nixlore.dev>
References: <129897@nixpkgs.nixlore.dev> <129897.patch.2652e7194512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129897#discussion_r667512357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/geeqie/default.nix b/pkgs/applications/graphics/geeqie/default.nix
> @@ -56,7 +83,7 @@ stdenv.mkDerivation rec {
>  
>      license = licenses.gpl2Plus;
>  
> -    homepage = "http://geeqie.sourceforge.net";
> +    homepage = "https://github.com/BestImageViewer/geeqie";
>  
>      maintainers = with maintainers; [ jfrankenau pSub markus1189 ];

Can you remove the extra new lines from meta?
