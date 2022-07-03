From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-folders: init at 1.12.0
Date: Sun, 03 Jul 2022 07:05:26 +0000
Message-ID: <179933.rc912441160@nixpkgs.nixlore.dev>
In-Reply-To: <179933.rc912407588@nixpkgs.nixlore.dev>
References: <179933@nixpkgs.nixlore.dev> <179933.rc912407588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179933#discussion_r912441160
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/papirus-folders/default.nix b/pkgs/data/misc/papirus-folders/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  meta = with lib; {
> +    description = ''
> +      papirus-folders is a bash script that allows changing the color of
> +      folders in Papirus icon theme and its forks (which based on version 20171007 and newer).
> +    '';

corrected
