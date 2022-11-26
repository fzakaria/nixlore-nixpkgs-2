From: "borgmanJeremy" <borgmanJeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: add darwin support
Date: Sat, 26 Nov 2022 16:00:54 +0000
Message-ID: <202228.rc1032804263@nixpkgs.nixlore.dev>
In-Reply-To: <202228.rc1028896026@nixpkgs.nixlore.dev>
References: <202228@nixpkgs.nixlore.dev> <202228.rc1028896026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202228#discussion_r1032804263
X-GitHub-Login: borgmanJeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flameshot/default.nix b/pkgs/tools/misc/flameshot/default.nix
> @@ -33,6 +33,6 @@ mkDerivation rec {
>      homepage = "https://github.com/flameshot-org/flameshot";
>      maintainers = with maintainers; [ scode oxalica ];
>      license = licenses.gpl3Plus;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

I guess I explicitly just added Darwin since I had not tested on any of the BSD's. I'm fine with either way.
