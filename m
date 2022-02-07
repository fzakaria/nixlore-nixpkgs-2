From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.@uppy/companion: init at 3.1.1
Date: Mon, 07 Feb 2022 14:15:36 +0000
Message-ID: <148330.rc800696813@nixpkgs.nixlore.dev>
In-Reply-To: <148330.rc800691928@nixpkgs.nixlore.dev>
References: <148330@nixpkgs.nixlore.dev> <148330.rc800691928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148330#discussion_r800696813
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -415,6 +415,10 @@ let
>        buildInputs = [ pkgs.libusb1 ];
>      };
>  
> +    uppy-companion = super."@uppy/companion".override {
> +      name = "uppy-companion";

https://github.com/NixOS/nixpkgs/blob/6748e4d66376675407eaaaa2858786028242deeb/pkgs/development/node-packages/default.nix#L134-L137
