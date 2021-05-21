From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.5 -> 6.7
Date: Fri, 21 May 2021 23:23:39 +0000
Message-ID: <123930.rc637295549@nixpkgs.nixlore.dev>
In-Reply-To: <123930.rc637267143@nixpkgs.nixlore.dev>
References: <123930@nixpkgs.nixlore.dev> <123930.rc637267143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123930#discussion_r637295549
X-GitHub-Login: mitchmindtree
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

I think [this line](https://github.com/Ardour/ardour/blob/master/libs/ardour/ardour/ardour.h#L11-L12) in the src is what lead me to think this was `gpl2Plus` - is there somewhere the ardour folks specify it's gpl2 only?
