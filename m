From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2020.19 -> 1.2020.26
Date: Wed, 13 Jan 2021 15:55:01 +0000
Message-ID: <108563.rc556632528@nixpkgs.nixlore.dev>
In-Reply-To: <108563.patch.2025ca9528f9@nixpkgs.nixlore.dev>
References: <108563@nixpkgs.nixlore.dev> <108563.patch.2025ca9528f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108563#discussion_r556632528
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/plantuml/default.nix b/pkgs/tools/misc/plantuml/default.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://plantuml.sourceforge.net/";
>      # "plantuml -license" says GPLv3 or later
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ bjornfor ];
> +    maintainers = with maintainers; [ bjornfor Mogria ];

I was really confused that the user of this commit and the author of PR doesn't match, but I will just assume this is another account.
