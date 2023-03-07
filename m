From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwirediff: init at unstable-2022-01-15
Date: Tue, 07 Mar 2023 13:51:51 +0000
Message-ID: <216364.rc1127893281@nixpkgs.nixlore.dev>
In-Reply-To: <216364.rc1127870104@nixpkgs.nixlore.dev>
References: <216364@nixpkgs.nixlore.dev> <216364.rc1127870104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216364#discussion_r1127893281
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/qtwirediff/default.nix b/pkgs/applications/networking/sniffers/qtwirediff/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [
> +    qtbase
> +    qtwayland
> +  ];
> +
> +  postInstall = ''
> +    mkdir $out/bin
> +    cp qtwirediff $out/bin

Yes I think you right. I think I can also remove the ```mkdir $out/bin``` when using install like that.
