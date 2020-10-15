From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cdktf-cli: init at 0.0.19
Date: Thu, 15 Oct 2020 15:01:16 +0000
Message-ID: <99602.rc505615220@nixpkgs.nixlore.dev>
In-Reply-To: <99602.patch.c3d0d5da18ef@nixpkgs.nixlore.dev>
References: <99602@nixpkgs.nixlore.dev> <99602.patch.c3d0d5da18ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99602#discussion_r505615220
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -17,6 +17,7 @@
>  , "bower2nix"
>  , "browserify"
>  , "castnow"
> +, {"cdktf-cli": "next"}

Unstable releases are generally only used on exceptional circumstances. Are there any particular reasons for specifying `next`?
