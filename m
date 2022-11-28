From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 28 Nov 2022 22:39:28 +0000
Message-ID: <202015.rc1034122399@nixpkgs.nixlore.dev>
In-Reply-To: <202015.patch.743fdc3a47e8@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.patch.743fdc3a47e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034122399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -134,5 +135,6 @@ buildPythonPackage rec {
>      license = licenses.gpl3Only;
>      platforms = platforms.mesaPlatforms;
>      maintainers = with maintainers; [ LunNova ];
> +    broken = stdenv.isDarwin;

Please add a comment why.
