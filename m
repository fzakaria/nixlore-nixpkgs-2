From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontfor: init at 0.3.1
Date: Mon, 15 Feb 2021 12:33:40 +0000
Message-ID: <113143.rc576160681@nixpkgs.nixlore.dev>
In-Reply-To: <113143.rc576110148@nixpkgs.nixlore.dev>
References: <113143@nixpkgs.nixlore.dev> <113143.rc576110148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113143#discussion_r576160681
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fontfor/default.nix b/pkgs/tools/misc/fontfor/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    expat
> +    freetype
> +  ];

I don't get these warnings whatsoever but it seems like it links to libfontconfig when I provide it to buildInputs.
