From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Mon, 16 Oct 2023 18:21:20 +0000
Message-ID: <259634.rc1361106943@nixpkgs.nixlore.dev>
In-Reply-To: <259634.rc1361075754@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev> <259634.rc1361075754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#discussion_r1361106943
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/owncloud-client/kdsingleapplication.nix b/pkgs/applications/networking/owncloud-client/kdsingleapplication.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-5YprRbfiFI2UGMJqDf+3VDwXV904USEpMEpoNm0g7KY=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ qtbase ];
> +
> +  dontWrapQtApps = true;
> +  cmakeFlags = [ "-DKDSingleApplication_QT6=true" ];

ditto re meta of internal library.
