From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: Make update script atomic
Date: Tue, 21 Mar 2023 16:47:01 +0000
Message-ID: <222383.rc1143707716@nixpkgs.nixlore.dev>
In-Reply-To: <222383.patch.e31eb9a58d62@nixpkgs.nixlore.dev>
References: <222383@nixpkgs.nixlore.dev> <222383.patch.e31eb9a58d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222383#discussion_r1143707716
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/update.sh b/pkgs/development/compilers/dart/update.sh
> @@ -3,7 +3,7 @@
>  
>  set -euo pipefail
>  
> -# so if the script fails, debug logs are on stdenv
> +# so if the script fails, debug logs are on stderr

too much love for nix :)
