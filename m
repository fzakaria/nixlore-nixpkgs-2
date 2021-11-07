From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloop: 1.4.9 -> 1.4.11
Date: Sun, 07 Nov 2021 23:13:59 +0000
Message-ID: <144673.rc744332138@nixpkgs.nixlore.dev>
In-Reply-To: <144673.rc743515946@nixpkgs.nixlore.dev>
References: <144673@nixpkgs.nixlore.dev> <144673.rc743515946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144673#discussion_r744332138
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -10,34 +10,34 @@
> [...]
>  
>      platform = if stdenv.isLinux && stdenv.isx86_64 then "x86_64-pc-linux"
> -               else if stdenv.isDarwin && stdenv.isx86_64 then "x86_64-apple-darwin"
> -               else throw "unsupported platform";
> +    else if stdenv.isDarwin && stdenv.isx86_64 then "x86_64-apple-darwin"
> +    else throw "unsupported platform";
>  
>      phases = [ "installPhase" ];

Fixed!
