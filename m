From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Mon, 11 Apr 2022 12:38:08 +0000
Message-ID: <157178.rc847279227@nixpkgs.nixlore.dev>
In-Reply-To: <157178.rc830448080@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev> <157178.rc830448080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#discussion_r847279227
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/belcard/default.nix b/pkgs/development/libraries/belcard/default.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "belcard";
> -  version = "5.0.55";
> +  version = "5.0.66";

Both tags are on the same commit, so no hash bumps. This is more of a semantic change. (belcard is part of the larger linphone sdk and historically followed version bumps even though nothing changed inside of it.)
