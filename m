From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: Add update script; update versions
Date: Sun, 29 Nov 2020 03:47:33 +0000
Message-ID: <105311.rc532150436@nixpkgs.nixlore.dev>
In-Reply-To: <105311.rc532130117@nixpkgs.nixlore.dev>
References: <105311@nixpkgs.nixlore.dev> <105311.rc532130117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105311#discussion_r532150436
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -100,6 +100,9 @@ mapAliases ({
>    cv = progress; # added 2015-09-06
>    d1x_rebirth = dxx-rebirth; # added 2018-04-25
>    d2x_rebirth = dxx-rebirth; # added 2018-04-25
> +  dart_old = throw "dart_old has been removed."; # added 2020-11-28

Thanks, I also mentioned `dart-beta`.
