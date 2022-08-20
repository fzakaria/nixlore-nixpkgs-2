From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wofi-emoji: 2021-05-24 -> 2022-08-19
Date: Sat, 20 Aug 2022 07:12:16 +0000
Message-ID: <187494.rc950661140@nixpkgs.nixlore.dev>
In-Reply-To: <187494.rc950546038@nixpkgs.nixlore.dev>
References: <187494@nixpkgs.nixlore.dev> <187494.rc950546038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187494#discussion_r950661140
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
> @@ -1,30 +1,27 @@
> [...]
> -    rev = "bfe35c1198667489023109f6843217b968a35183";
> -    sha256 = "sha256-wMIjTUCVn4uF0cpBkPfs76NRvwS0WhGGJRy9vvtmVWQ=";
> +    rev = "c5ecb4f0f164aedb046f52b5eacac889609c8522";
> +    sha256 = "1wq276bhf9x24ds13b2dwa69cjnr207p6977hr4bsnczryg609rh";
>    };
>  
> +  buildInputs = [ wofi wtype wl-clipboard ];
>    nativeBuildInputs = [ jq ];

Is this just formatting sugar, or does this have a purpose?
