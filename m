From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Wed, 02 Feb 2022 21:02:35 +0000
Message-ID: <157197.rc798009940@nixpkgs.nixlore.dev>
In-Reply-To: <157197.patch.df600977da19@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.patch.df600977da19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r798009940
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/btdu/default.nix b/pkgs/tools/misc/btdu/default.nix
> @@ -40,7 +40,8 @@ stdenv.mkDerivation rec {
>      '';
>  
>  
> -    nativeBuildInputs = [ ldc dub gdc dtools dmd ncurses ];
> +    nativeBuildInputs = [ dub gdc dmd ];

that's still 2 compilers: gdc and dmd. According to the d wiki ldc is better than dmd, and gdc is too old to compiler btdu.

https://wiki.dlang.org/Compilers
