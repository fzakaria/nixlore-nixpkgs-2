From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: fix jvm compatibility, startup crashes and sound, add passthru.updateScript
Date: Wed, 25 Jan 2023 16:56:34 +0000
Message-ID: <181422.rc1086906234@nixpkgs.nixlore.dev>
In-Reply-To: <181422.patch.6c8d7891746e@nixpkgs.nixlore.dev>
References: <181422@nixpkgs.nixlore.dev> <181422.patch.6c8d7891746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181422#discussion_r1086906234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
> @@ -79,4 +77,12 @@ stdenv.mkDerivation rec {
>      license = licenses.unfree;
>      maintainers = with maintainers; [ bbigras ];
>    };
> +
> +  passthru.updateScript = writeScript "starsector-update-script" ''

meta should always be last.
