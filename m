From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ucg: rewrite tests
Date: Sat, 30 Oct 2021 06:36:07 +0000
Message-ID: <143708.rc739616844@nixpkgs.nixlore.dev>
In-Reply-To: <143708.patch.dc4e3b543dd2@nixpkgs.nixlore.dev>
References: <143708@nixpkgs.nixlore.dev> <143708.patch.dc4e3b543dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143708#discussion_r739616844
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ucg/default.nix b/pkgs/tools/text/ucg/default.nix
> @@ -22,6 +19,20 @@ in stdenv.mkDerivation {
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
>    buildInputs = [ pcre ];
>  
> +  installCheckPhase = ''

Be sure to specify doInstallCheck = true so this runs
