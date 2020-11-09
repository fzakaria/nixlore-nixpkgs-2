From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Mon, 09 Nov 2020 02:45:17 +0000
Message-ID: <103160.rc519525156@nixpkgs.nixlore.dev>
In-Reply-To: <103160.rc519484654@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev> <103160.rc519484654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#discussion_r519525156
X-GitHub-Login: SuperSandro2000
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

I think we should use system libs if they are available or add a comment to use them in the future except if they are heavily patched.
