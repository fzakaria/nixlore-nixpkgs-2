From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] digikam: 7.3.0 -> 7.4.0
Date: Tue, 21 Dec 2021 23:34:11 +0000
Message-ID: <151388.rc773505276@nixpkgs.nixlore.dev>
In-Reply-To: <151388.rc772187120@nixpkgs.nixlore.dev>
References: <151388@nixpkgs.nixlore.dev> <151388.rc772187120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151388#discussion_r773505276
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
> @@ -55,14 +55,14 @@
> [...]
> -    url = "mirror://kde/stable/${pname}/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-la6pO+HP05u1IzO4Kz5Xv2gIDH0TGddU0WeiD22+RVE=";
> +    url = "mirror://kde/stable/${pname}/${version}/digiKam-${version}.tar.xz";
> +    sha256 = "sha256-0Iq2bacyu0SbwQEG7BHdne+ls1Yt7TdBsEHbuqcVUEo=";
>    };
>  
> -  nativeBuildInputs = [ cmake doxygen extra-cmake-modules kdoctools wrapGAppsHook ];
> +  nativeBuildInputs = [ cmake doxygen extra-cmake-modules kdoctools wrapGAppsHook wrapQtAppsHook ];

Went ahead and reverted this part.
