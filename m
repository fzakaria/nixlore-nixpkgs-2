From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Wed, 15 Nov 2023 11:26:06 +0000
Message-ID: <260580.rc1394071231@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1391334539@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1391334539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1394071231
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,28 @@
> [...]
> -    substituteInPlace $out/share/applications/viber.desktop \
> -      --replace /opt/viber/Viber $out/opt/viber/Viber \
> -      --replace /usr/share/ $out/share/
> +{ callPackage, buildFHSEnv }:
> +let
> +  unwrapped = callPackage ./unwrapped.nix { };
> +in
> +buildFHSEnv

Could you give me some references? What time frame are we talking for the patches?
