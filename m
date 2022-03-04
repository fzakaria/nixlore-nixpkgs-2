From: "nepet" <nepet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clightning: add darwin support
Date: Fri, 04 Mar 2022 14:59:25 +0000
Message-ID: <162395.rc819643354@nixpkgs.nixlore.dev>
In-Reply-To: <162395.rc818846990@nixpkgs.nixlore.dev>
References: <162395@nixpkgs.nixlore.dev> <162395.rc818846990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162395#discussion_r819643354
X-GitHub-Login: nepet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/clightning/default.nix b/pkgs/applications/blockchains/clightning/default.nix
> @@ -56,6 +66,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/ElementsProject/lightning";
>      maintainers = with maintainers; [ jb55 prusnak ];
>      license = licenses.mit;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ [ "x86_64-darwin" ];

done
