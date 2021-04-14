From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-adblock: init at 1.4
Date: Wed, 14 Apr 2021 20:22:03 +0000
Message-ID: <119367.rc613561626@nixpkgs.nixlore.dev>
In-Reply-To: <119367.rc612803847@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev> <119367.rc612803847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367#discussion_r613561626
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/spotify-adblock.nix b/pkgs/applications/audio/spotify/spotify-adblock.nix
> @@ -0,0 +1,159 @@
> [...]
> +  # this should be enough for build:
> +  #git clone --depth 1  https://bitbucket.org/chromiumembedded/cef.git --branch 3729
> +  # -> 30 MByte
> +
> +  meta = with lib; {
> +    description = "Spotify adblocker for Linux";
> +    homepage = "https://github.com/abba23/spotify-adblock-linux";
> +    license = licenses.gpl3;

only
