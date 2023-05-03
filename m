From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Wed, 03 May 2023 04:06:31 +0000
Message-ID: <229281.rc1183221048@nixpkgs.nixlore.dev>
In-Reply-To: <229281.rc1182029621@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.rc1182029621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1183221048
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpuppr/default.nix b/pkgs/applications/graphics/vpuppr/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    copyDesktopItems
> +  ];
> +
> +  libs = [

If so, you don't need libs. `autoPatchelfHook` picks up the buildInputs dependencies.
