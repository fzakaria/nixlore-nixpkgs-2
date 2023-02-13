From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-mobile/qmlkonsole: init at 23.01.0
Date: Mon, 13 Feb 2023 16:42:43 +0000
Message-ID: <216171.rc1104744366@nixpkgs.nixlore.dev>
In-Reply-To: <216171.patch.551245d6c463@nixpkgs.nixlore.dev>
References: <216171@nixpkgs.nixlore.dev> <216171.patch.551245d6c463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216171#discussion_r1104744366
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/default.nix b/pkgs/applications/plasma-mobile/default.nix
> @@ -80,6 +80,7 @@ let
>        plasmatube = callPackage ./plasmatube {};
>        spacebar = callPackage ./spacebar.nix { inherit srcs; };
>        tokodon = callPackage ./tokodon.nix {};
> +      qmlkonsole = callPackage ./qmlkonsole.nix {};

Please keep alphabetized (`sort` order).
