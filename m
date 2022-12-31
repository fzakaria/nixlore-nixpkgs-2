From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: init at 0.6.38
Date: Sat, 31 Dec 2022 16:46:29 +0000
Message-ID: <208393.rc1059662417@nixpkgs.nixlore.dev>
In-Reply-To: <208393.rc1059660489@nixpkgs.nixlore.dev>
References: <208393@nixpkgs.nixlore.dev> <208393.rc1059660489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208393#discussion_r1059662417
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/oculante/default.nix b/pkgs/applications/graphics/oculante/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, netcat
> +, libX11
> +, libXcursor
> +, libXrandr
> +, libXi
> +, libGL
> +, stdenv
> +, libobjc

I am not sure about this since inheriting darwin seems pretty common in nixpkgs - https://github.com/NixOS/nixpkgs/blob/59004d7cf0701f1c1f12d1a91cfe78109ded1ed0/pkgs/development/web/deno/default.nix#L9 ?
