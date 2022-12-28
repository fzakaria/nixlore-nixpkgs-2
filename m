From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Cura 5.2.1
Date: Wed, 28 Dec 2022 18:13:35 +0000
Message-ID: <208124.rc1058518253@nixpkgs.nixlore.dev>
In-Reply-To: <208124.patch.acfdd7d4e4ee@nixpkgs.nixlore.dev>
References: <208124@nixpkgs.nixlore.dev> <208124.patch.acfdd7d4e4ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208124#discussion_r1058518253
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
> @@ -52,7 +67,11 @@ mkDerivation rec {
>  
>    postFixup = ''
>      wrapPythonPrograms
> -    wrapQtApp $out/bin/cura
> +
> +    # find $out/bin

~~Leftover debug code?~~

Missed that this isn't ready for review.
