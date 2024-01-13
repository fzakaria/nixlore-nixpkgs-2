From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusbp: init at 1.3.0 AND pololu-tic: init at 1.8.1
Date: Sat, 13 Jan 2024 19:31:35 +0000
Message-ID: <224796.rc1451592755@nixpkgs.nixlore.dev>
In-Reply-To: <224796.patch.1fdb3bb1c1f7@nixpkgs.nixlore.dev>
References: <224796@nixpkgs.nixlore.dev> <224796.patch.1fdb3bb1c1f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224796#discussion_r1451592755
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pololu-tic/package.nix b/pkgs/by-name/po/pololu-tic/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "sha256-C/v5oaC5zZwm+j9CbFaDW+ebzHxPVb8kZLg9c0HyPbc=";
> +  };
> +
> +  outputs = [ "out" "dev" ];
> +
> +  nativeBuildInputs = [ cmake pkg-config qt5.wrapQtAppsHook ];
> +  propagatedBuildInputs = [ libusbp ];
> +  buildInputs = [ qt5.qtbase ];

Same comments :)
