From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink-twitch-gui-bin: 1.11.0 -> 2.0.0
Date: Fri, 25 Feb 2022 15:55:17 +0000
Message-ID: <159783.rc814884665@nixpkgs.nixlore.dev>
In-Reply-To: <159783.patch.e5747afa6b14@nixpkgs.nixlore.dev>
References: <159783@nixpkgs.nixlore.dev> <159783.patch.e5747afa6b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159783#discussion_r814884665
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
> @@ -39,14 +39,14 @@ let
> [...]
>      url = "https://github.com/streamlink/${basename}/releases/download/v${version}/${basename}-v${version}-${arch}.tar.gz";
>      sha256 =
>        if arch == "linux64"
>        then
> -        "0y96nziavvpdvrpn58p6a175kaa8cgadp19rnbm250x9cypn1d9y"
> +        "sha256-5AgQ+nvv/J493Zi+F+6QRT/DGg8JyusXsP5qVuXtiG4="
>        else
>          "0sfmhqf55w7wavqy4idsqpkf5p7l8sapjxap6xvyzpz4z5z6xr7y";

also this probably should be updated. The line 51 hash.
