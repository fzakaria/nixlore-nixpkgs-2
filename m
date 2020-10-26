From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Mon, 26 Oct 2020 21:44:40 +0000
Message-ID: <90430.rc512287936@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r512287936
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
> @@ -9,11 +12,18 @@ stdenv.mkDerivation rec {
>      sha256 = "0cdvbancr7y4nrj8257y5n45hmhizr8isynagy4fpsnpammv8pi6";
>    };
>  
> +  postUnpack = ''

Why is this not part of the `patchPhase` instead?
