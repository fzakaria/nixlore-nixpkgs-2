From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-client: 3.2.2 -> 3.2.3
Date: Fri, 25 Jun 2021 20:20:56 +0000
Message-ID: <128092.rc659016244@nixpkgs.nixlore.dev>
In-Reply-To: <128092.rc658923362@nixpkgs.nixlore.dev>
References: <128092@nixpkgs.nixlore.dev> <128092.rc658923362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128092#discussion_r659016244
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -53,6 +54,7 @@ mkDerivation rec {
>      qtgraphicaleffects
>      qtwebsockets
>      sqlite
> +    inkscape

Good catch by @SuperSandro2000.

Inkscape should indeed only be required for building nextcloud-client, not for running the built nextcloud-client.
