From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metapixel: init at 1.0.2
Date: Sun, 17 Jan 2021 13:25:21 +0000
Message-ID: <109567.rc559181232@nixpkgs.nixlore.dev>
In-Reply-To: <109567.rc559179035@nixpkgs.nixlore.dev>
References: <109567@nixpkgs.nixlore.dev> <109567.rc559179035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109567#discussion_r559181232
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/metapixel/default.nix b/pkgs/tools/graphics/metapixel/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "schani";
> +    repo = "metapixel";
> +    rev = "98ee9daa093b6c334941242e63f90b1c2876eb4f";
> +    fetchSubmodules = true;
> +    sha256 = "0r7n3a6bvcxkbpda4mwmrpicii09iql5z69nkjqygkwxw7ny3309";
> +  };
> +
> +  makeFlags = [ "PREFIX=build" "metapixel" ];

I think I actually have to just drop the PREFIX part. the compile step does not use it, and the install script does the funky man page stuff. Nice catch.
