From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timg: init at v1.4.0
Date: Wed, 14 Apr 2021 14:58:46 +0000
Message-ID: <119394.rc613326315@nixpkgs.nixlore.dev>
In-Reply-To: <119394.rc613008682@nixpkgs.nixlore.dev>
References: <119394@nixpkgs.nixlore.dev> <119394.rc613008682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119394#discussion_r613326315
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/timg/default.nix b/pkgs/tools/graphics/timg/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    libexif
> +    libjpeg
> +    zlib
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    git

Fixed it in a better way now by telling `cmake` to not do that: ` -DTIMG_VERSION_FROM_GIT=Off`
