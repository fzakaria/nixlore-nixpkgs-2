From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: init at 2.2.3
Date: Mon, 01 Feb 2021 18:27:51 +0000
Message-ID: <111366.rc568045255@nixpkgs.nixlore.dev>
In-Reply-To: <111366.rc567359712@nixpkgs.nixlore.dev>
References: <111366@nixpkgs.nixlore.dev> <111366.rc567359712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111366#discussion_r568045255
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fishnet/default.nix b/pkgs/servers/fishnet/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rmdir ./assets
> +    ln -snf ${assets}/${assets.relAssetsPath} ./assets
> +  '';
> +
> +  meta = with lib; {
> +    description = "Distributed Stockfish analysis for lichess.org";
> +    homepage = "https://github.com/niklasf/fishnet";
> +    license = licenses.gpl3;

Assets are stockfish which is licensed gpl3Only. Fishnet itself is gpl3Plus.
