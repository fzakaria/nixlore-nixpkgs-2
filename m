From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Wed, 25 Nov 2020 20:26:17 +0000
Message-ID: <103160.rc530626351@nixpkgs.nixlore.dev>
In-Reply-To: <103160.rc519484654@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev> <103160.rc519484654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#discussion_r530626351
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jpeg-xl/default.nix b/pkgs/development/libraries/jpeg-xl/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    libpng
> +    libwebp
> +    openexr
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +  ];

Fine by me, but then we first need to have a good look into whether they changed important stuff or not.
