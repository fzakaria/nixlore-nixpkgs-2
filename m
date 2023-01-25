From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: 0.3.1 -> 0.4
Date: Wed, 25 Jan 2023 18:01:52 +0000
Message-ID: <212600.rc1086987336@nixpkgs.nixlore.dev>
In-Reply-To: <212600.rc1086939112@nixpkgs.nixlore.dev>
References: <212600@nixpkgs.nixlore.dev> <212600.rc1086939112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212600#discussion_r1086987336
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -88,9 +98,10 @@ stdenv.mkDerivation rec {
>        - Limited to 2000 SLOC to promote hackability
>        - Tied to as few external dependencies as possible
>      '';
> -    license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ AndersonTorres ];
> +    changelog = "https://github.com/djpohly/dwl/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [ lib.maintainers.AndersonTorres ];

Yes but what did `with` do to you here? It's not like there's going to be more stuff *inside the maintainers list*. It's just a list.
