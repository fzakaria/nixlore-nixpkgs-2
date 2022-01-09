From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sun, 09 Jan 2022 06:54:58 +0000
Message-ID: <154051.rc780742225@nixpkgs.nixlore.dev>
In-Reply-To: <154051.rc780720061@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev> <154051.rc780720061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#discussion_r780742225
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
> @@ -1,15 +1,16 @@
> [...]
> -in mkDerivation rec {
> -  pname = "multimc";
> -  version = "unstable-2021-09-08";
> +in
> +mkDerivation rec {
> +  pname = "polymc";
> +  version = "1.0.4";
>    src = fetchFromGitHub {

done
