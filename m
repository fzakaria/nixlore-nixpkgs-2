From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Tue, 18 Apr 2023 09:13:49 +0000
Message-ID: <195473.rc1169742051@nixpkgs.nixlore.dev>
In-Reply-To: <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.patch.3a483aee0ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1169742051
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -1,182 +1,17 @@
> [...]
>    meta = with lib; {
>      homepage = "https://www.spotify.com/";
>      description = "Play music from the Spotify music service";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ eelco ftrvxmtrx sheenobu mudri timokau ma27 ];
> -    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ eelco ftrvxmtrx sheenobu timokau ma27 ];

Could you remove these people from the Darwin meta and add yourself instead? They only maintain the Linux package.
