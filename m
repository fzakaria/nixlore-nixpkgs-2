From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-cobol: 2.2 -> 3.1.2
Date: Mon, 25 Jan 2021 18:01:56 +0000
Message-ID: <110791.rc563931227@nixpkgs.nixlore.dev>
In-Reply-To: <110791.patch.80027b2272b9@nixpkgs.nixlore.dev>
References: <110791@nixpkgs.nixlore.dev> <110791.patch.80027b2272b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110791#discussion_r563931227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnu-cobol/default.nix b/pkgs/development/compilers/gnu-cobol/default.nix
> @@ -31,8 +28,8 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "An open-source COBOL compiler";
> -    homepage = "https://sourceforge.net/projects/open-cobol/";
> -    license = licenses.gpl3;
> +    homepage = "https://sourceforge.net/projects/gnucobol/";
> +    license = with licenses; [ gpl3Only lgpl3Only ];
>      maintainers = with maintainers; [ ericsagnes ];
>      platforms = with platforms; linux ++ darwin;

Maybe we want to replace that with all.
