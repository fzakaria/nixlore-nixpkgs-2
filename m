From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix some deps
Date: Sat, 29 Apr 2023 22:56:45 +0000
Message-ID: <226451.rc1181138077@nixpkgs.nixlore.dev>
In-Reply-To: <226451.patch.b4b7c759b63b@nixpkgs.nixlore.dev>
References: <226451@nixpkgs.nixlore.dev> <226451.patch.b4b7c759b63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226451#discussion_r1181138077
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -29,6 +29,9 @@ let
>      procps
>      usbutils
>  
> +    # It tries to execute xdg-user-dir and spams the log with commant not founds

`s/commant/command/`
