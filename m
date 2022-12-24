From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libusb1 - enable build with examples
Date: Sat, 24 Dec 2022 14:09:55 +0000
Message-ID: <207513.rc1056826939@nixpkgs.nixlore.dev>
In-Reply-To: <207513.patch.2b3fd040341c@nixpkgs.nixlore.dev>
References: <207513@nixpkgs.nixlore.dev> <207513.patch.2b3fd040341c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207513#discussion_r1056826939
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -45,6 +58,10 @@ stdenv.mkDerivation rec {
>      '';
>      platforms = platforms.all;
>      license = licenses.lgpl21Plus;
> -    maintainers = with maintainers; [ prusnak ];
> +    maintainers = with maintainers; [ prusnak snick ];
>    };
>  }
> +

Remove these empty lines
