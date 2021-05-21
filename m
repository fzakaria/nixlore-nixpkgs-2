From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.5 -> 6.7
Date: Fri, 21 May 2021 22:34:29 +0000
Message-ID: <123930.rc637270228@nixpkgs.nixlore.dev>
In-Reply-To: <123930.rc637267143@nixpkgs.nixlore.dev>
References: <123930@nixpkgs.nixlore.dev> <123930.rc637267143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123930#discussion_r637270228
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -183,8 +177,8 @@ stdenv.mkDerivation rec {
>        https://community.ardour.org/donate
>      '';
>      homepage = "https://ardour.org/";
> -    license = licenses.gpl2Plus;
> +    license = licenses.gpl2;

`gpl2Plus` seems to be incorrect indeed, though.
