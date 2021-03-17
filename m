From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sway: 1.5 -> 1.6; wlroots: 1.12 -> 1.13
Date: Wed, 17 Mar 2021 12:10:01 +0000
Message-ID: <116544.rc595957063@nixpkgs.nixlore.dev>
In-Reply-To: <116544.rc595948147@nixpkgs.nixlore.dev>
References: <116544@nixpkgs.nixlore.dev> <116544.rc595948147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116544#discussion_r595957063
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/waybox/default.nix b/pkgs/applications/window-managers/waybox/default.nix
> @@ -41,5 +41,6 @@ stdenv.mkDerivation rec {
>      license = licenses.mit;
>      maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.linux;
> +    broken = true;

There doesn't seem to be any upstream development in the past half year or so, so I marked it as broken for now. I'll add a note, and I guess we'll see what the status is when the final version of wlroots 0.13 is released.
