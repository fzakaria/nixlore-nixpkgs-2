From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: propagate libgdata
Date: Thu, 16 Dec 2021 04:29:16 +0000
Message-ID: <150044.rc770216284@nixpkgs.nixlore.dev>
In-Reply-To: <150044.patch.47a8b15664f4@nixpkgs.nixlore.dev>
References: <150044@nixpkgs.nixlore.dev> <150044.patch.47a8b15664f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150044#discussion_r770216284
X-GitHub-Login: jtojnar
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

Could you please move it onto a separate line and add the explanation into the source code? It will be more easily visible than trying `git blame` on a single line that somewhat often changes.
