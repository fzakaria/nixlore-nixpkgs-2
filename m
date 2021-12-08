From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molot-lite: 1.0.0 -> 1.1.0
Date: Wed, 08 Dec 2021 21:06:38 +0000
Message-ID: <149613.rc765245660@nixpkgs.nixlore.dev>
In-Reply-To: <149613.rc764934629@nixpkgs.nixlore.dev>
References: <149613@nixpkgs.nixlore.dev> <149613.rc764934629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149613#discussion_r765245660
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/molot-lite/default.nix b/pkgs/applications/audio/molot-lite/default.nix
> @@ -1,18 +1,18 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "0xbvicfk1rgp01nlg6hlym9bnygry0nrbv88mv7w6hnacvl63ba4";
> +    sha256 = "sha256-0tmobsdCNon6udbkbQw7+EYQKBg2oaXlHIgNEf9U3XE=";
>    };
>  
> -  buildInputs = [ lv2 ];
> +  buildInputs = [ lv2 cairo pkg-config ];

Ah, yes, of course!
