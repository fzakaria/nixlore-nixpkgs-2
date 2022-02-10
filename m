From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: re-init at 0.8.2
Date: Thu, 10 Feb 2022 23:53:15 +0000
Message-ID: <159057.rc804249203@nixpkgs.nixlore.dev>
In-Reply-To: <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
References: <159057@nixpkgs.nixlore.dev> <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159057#discussion_r804249203
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -1,31 +1,113 @@
> [...]
> 
>    meta = with lib; {
>      description = "Cross-platform desktop tool to manage your flipper device";
>      homepage = "https://flipperzero.one/";
> -    license = licenses.unfree;
> -    maintainers = with maintainers; [ wolfangaukang ];
> -    platforms = [ "x86_64-linux" ];
> +    license = licenses.gpl3;

Shouldn't this be `gpl3Only` or `gpl3Plus`?
