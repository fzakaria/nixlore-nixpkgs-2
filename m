From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Xonotic fix 2
Date: Tue, 29 Dec 2020 07:25:38 +0000
Message-ID: <90282.rc549598063@nixpkgs.nixlore.dev>
In-Reply-To: <90282.rc549560718@nixpkgs.nixlore.dev>
References: <90282@nixpkgs.nixlore.dev> <90282.rc549560718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90282#discussion_r549598063
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
> @@ -88,6 +90,7 @@ let
>          install -Dm644 ../../misc/logos/xonotic_icon.svg \
>            $out/share/icons/hicolor/$size/xonotic.svg
>        done
> +      (cd ../d0_blind_id && make install)

That is in the general section before the lib.optionalString stanzas.
