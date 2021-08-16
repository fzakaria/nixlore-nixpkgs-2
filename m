From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iTerm2: 3.4.0 -> 3.4.8
Date: Mon, 16 Aug 2021 13:39:09 +0000
Message-ID: <134283.rc689546057@nixpkgs.nixlore.dev>
In-Reply-To: <134283.rc689528015@nixpkgs.nixlore.dev>
References: <134283@nixpkgs.nixlore.dev> <134283.rc689528015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134283#discussion_r689546057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -42,7 +48,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.iterm2.com/";
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ tricktron ];
> -    platforms = platforms.darwin;
> +    platforms = [ "x86_64-darwin" ];

yes
