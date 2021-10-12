From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: 2.0.14 -> 2.0.16
Date: Tue, 12 Oct 2021 18:21:35 +0000
Message-ID: <133597.rc727386803@nixpkgs.nixlore.dev>
In-Reply-To: <133597.rc727381523@nixpkgs.nixlore.dev>
References: <133597@nixpkgs.nixlore.dev> <133597.rc727381523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133597#discussion_r727386803
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
> @@ -60,8 +64,10 @@ stdenv.mkDerivation rec {
>      ++ optionals x11Support [ libX11 xorgproto ];
>  
>    dlopenBuildInputs = [ ]
> -    ++ optionals  alsaSupport [ alsa-lib audiofile ]
> +    ++ optionals alsaSupport [ alsa-lib audiofile ]

I disagree. Appending to `[ ]` keeps these lines tidy.
