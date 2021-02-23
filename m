From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hol: 10 -> 14
Date: Tue, 23 Feb 2021 14:21:00 +0000
Message-ID: <113724.rc581074381@nixpkgs.nixlore.dev>
In-Reply-To: <113724.rc580714920@nixpkgs.nixlore.dev>
References: <113724@nixpkgs.nixlore.dev> <113724.rc580714920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113724#discussion_r581074381
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/hol/default.nix b/pkgs/applications/science/logic/hol/default.nix
> @@ -81,8 +81,8 @@ stdenv.mkDerivation {
>      '';
>      homepage = "http://hol.sourceforge.net/";
>      license = licenses.bsd3;
> +    platforms = [ "x86_64-linux" ];
>      maintainers = with maintainers; [ mudri ];
>      platforms = with platforms; linux;

I am an idiot ;D
didn't notice duplicated platform declaration)
