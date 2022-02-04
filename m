From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btdu: init at 0.3.1
Date: Fri, 04 Feb 2022 13:16:08 +0000
Message-ID: <157197.rc799455130@nixpkgs.nixlore.dev>
In-Reply-To: <157197.rc798009940@nixpkgs.nixlore.dev>
References: <157197@nixpkgs.nixlore.dev> <157197.rc798009940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157197#discussion_r799455130
X-GitHub-Login: AtilaSaraiva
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

yeah I got to this point already haha, thx anyway! I'm now trying to figure out the reference thing u suggested I do. There isn't any sort of documentation on the script so it's been hard.
