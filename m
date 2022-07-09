From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: only run install check
Date: Sat, 09 Jul 2022 19:32:09 +0000
Message-ID: <180879.rc917301107@nixpkgs.nixlore.dev>
In-Reply-To: <180879.patch.2d8f2d938c8c@nixpkgs.nixlore.dev>
References: <180879@nixpkgs.nixlore.dev> <180879.patch.2d8f2d938c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180879#discussion_r917301107
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/bison/default.nix b/pkgs/development/tools/parsing/bison/default.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = true;

doCheck = false to be explicit?
