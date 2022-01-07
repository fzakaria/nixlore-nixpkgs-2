From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: propagate libgdata
Date: Fri, 07 Jan 2022 15:06:43 +0000
Message-ID: <150044.rc780323202@nixpkgs.nixlore.dev>
In-Reply-To: <150044.rc770216284@nixpkgs.nixlore.dev>
References: <150044@nixpkgs.nixlore.dev> <150044.rc770216284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150044#discussion_r780323202
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
> @@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
>      libcanberra-gtk3 pcre libphonenumber boost protobuf
>    ];
>  
> -  propagatedBuildInputs = [ libsecret nss nspr libical db libsoup ];
> +  propagatedBuildInputs = [ libsecret nss nspr libical db libsoup libgdata ];

Done.
