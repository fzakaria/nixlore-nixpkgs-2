From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 7zz: 21.01 -> 21.04
Date: Wed, 10 Nov 2021 01:19:28 +0000
Message-ID: <145031.rc746173304@nixpkgs.nixlore.dev>
In-Reply-To: <145031.patch.fc7f1c7792fd@nixpkgs.nixlore.dev>
References: <145031@nixpkgs.nixlore.dev> <145031.patch.fc7f1c7792fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145031#discussion_r746173304
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -1,47 +1,45 @@
> [...]
> -  buildInputs = [ stdenv.cc.cc.lib ];
> +  nativeBuildInputs = [ gnugrep p7zip ];
>  
> -  dontBuild = true;
> +  enableParallelBuilding = true;
>  
>    installPhase = ''
> -    runHook preInstall

i have been told that these are important for overrides?
