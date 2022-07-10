From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: build from source
Date: Sun, 10 Jul 2022 08:41:41 +0000
Message-ID: <180798.rc917361744@nixpkgs.nixlore.dev>
In-Reply-To: <180798.rc917258853@nixpkgs.nixlore.dev>
References: <180798@nixpkgs.nixlore.dev> <180798.rc917258853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180798#discussion_r917361744
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,48 +1,40 @@
> [...]
>    passthru.tests.navidrome = nixosTests.navidrome;
>  
>    meta = {
>      description = "Navidrome Music Server and Streamer compatible with Subsonic/Airsonic";
>      homepage = "https://www.navidrome.org/";
> -    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      license = licenses.gpl3Only;
>      platforms = [ "x86_64-linux" "aarch64-linux" ];

Why not `lib.platforms.unix`?
