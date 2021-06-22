From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Tue, 22 Jun 2021 16:38:52 +0000
Message-ID: <103160.rc656398413@nixpkgs.nixlore.dev>
In-Reply-To: <103160.rc519484654@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev> <103160.rc519484654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#discussion_r656398413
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

I've added a comment.
