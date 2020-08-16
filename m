From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Submit/3dslicer binary
Date: Sun, 16 Aug 2020 02:24:24 +0000
Message-ID: <95514.rc471055341@nixpkgs.nixlore.dev>
In-Reply-To: <95514.patch.283235014fa6@nixpkgs.nixlore.dev>
References: <95514@nixpkgs.nixlore.dev> <95514.patch.283235014fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95514#discussion_r471055341
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/3dslicer-binary/default.nix b/pkgs/applications/misc/3dslicer-binary/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +      pkgs.mysql56
> +      pkgs.postgresql.lib
> +    ] 
> +    ++ ( with pkgs.qt5; [qtbase qtsvg qtwebengine qtscript qtxmlpatterns]);
> +
> +  meta = with stdenv.lib; {
> +    description = "";

please add description
