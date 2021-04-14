From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Wed, 14 Apr 2021 00:24:30 +0000
Message-ID: <118377.rc612856536@nixpkgs.nixlore.dev>
In-Reply-To: <118377.rc612796328@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev> <118377.rc612796328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#discussion_r612856536
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clanlib/default.nix b/pkgs/development/libraries/clanlib/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    xlibsWrapper
> +    alsaLib
> +    libXrender
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sphair/ClanLib";
> +    description = "ClanLib is a cross platform toolkit library with a primary focus on game creation";

when i split the commits using some git foo, I must revered the description..fixing
