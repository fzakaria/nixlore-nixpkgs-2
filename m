From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Wed, 17 Mar 2021 11:56:12 +0000
Message-ID: <116544.rc595948147@nixpkgs.nixlore.dev>
In-Reply-To: <116544@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595948147
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/waybox/default.nix b/pkgs/applications/window-managers/waybox/default.nix
> @@ -41,5 +41,6 @@ stdenv.mkDerivation rec {
>      license = licenses.mit;
>      maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.linux;
> +    broken = true;

We should also notify the maintainers, especially if we mark something as broken.
cc @AndersonTorres (already in this thread but to make it explicit)

I'd assume that `waybox` is still in use so we should either override `wlroots` (0.12) or add a TODO comment if this is only temporary and will be dropped before this PR gets merged.
