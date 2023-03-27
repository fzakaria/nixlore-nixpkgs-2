From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotify-unwrapped: add macOS builds
Date: Mon, 27 Mar 2023 10:06:31 +0000
Message-ID: <195473.rc1149088038@nixpkgs.nixlore.dev>
In-Reply-To: <195473.rc1149083229@nixpkgs.nixlore.dev>
References: <195473@nixpkgs.nixlore.dev> <195473.rc1149083229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195473#discussion_r1149088038
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -1,181 +1,18 @@
> [...]
> -    '';
>  
>    meta = with lib; {
>      homepage = "https://www.spotify.com/";
>      description = "Play music from the Spotify music service";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ eelco ftrvxmtrx sheenobu mudri timokau ma27 ];

Could you add that to the commit message?
