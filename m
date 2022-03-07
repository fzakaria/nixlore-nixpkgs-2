From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weylus: build from source and fix desktop shortcut
Date: Mon, 07 Mar 2022 16:23:54 +0000
Message-ID: <161052.rc820874246@nixpkgs.nixlore.dev>
In-Reply-To: <161052.rc820840568@nixpkgs.nixlore.dev>
References: <161052@nixpkgs.nixlore.dev> <161052.rc820840568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161052#discussion_r820874246
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,71 +1,77 @@
> [...]
>    '';
>  
>    meta = with lib; {
>      description = "Use your tablet as graphic tablet/touch screen on your computer";
>      homepage = "https://github.com/H-M-H/Weylus";
>      license = with licenses; [ agpl3Only ];
>      maintainers = with maintainers; [ lom ];
> -    platforms = [ "x86_64-linux" ];

Ah, libva is only used on linux. https://github.com/H-M-H/Weylus/commit/b47e5f2818fac136fcdd839f01e2eeb3c46aceec
