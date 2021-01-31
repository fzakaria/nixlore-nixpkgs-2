From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: init at 2.2.3
Date: Sun, 31 Jan 2021 17:01:13 +0000
Message-ID: <111366.rc567454179@nixpkgs.nixlore.dev>
In-Reply-To: <111366.rc567359712@nixpkgs.nixlore.dev>
References: <111366@nixpkgs.nixlore.dev> <111366.rc567359712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111366#discussion_r567454179
X-GitHub-Login: SuperSandro2000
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

Also gpl3Only or gpl3Plus.

I'll add it anyway because so neither me or you will forget it.
