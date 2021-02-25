From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: fix media refresh
Date: Thu, 25 Feb 2021 04:51:15 +0000
Message-ID: <114266.rc582543855@nixpkgs.nixlore.dev>
In-Reply-To: <114266.rc582313828@nixpkgs.nixlore.dev>
References: <114266@nixpkgs.nixlore.dev> <114266.rc582313828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114266#discussion_r582543855
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -84,6 +84,7 @@ stdenv.mkDerivation rec {
>      fi
>      ln -s ${mastodon-assets}/public/assets public/assets
>      ln -s ${mastodon-assets}/public/packs public/packs
> +    ln -s /var/lib/mastodon/public-system public/system

Then how do you fix the error?
