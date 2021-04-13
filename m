From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotify-adblock: init at 1.4
Date: Tue, 13 Apr 2021 21:59:31 +0000
Message-ID: <119367.rc612803847@nixpkgs.nixlore.dev>
In-Reply-To: <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
References: <119367@nixpkgs.nixlore.dev> <119367.patch.ba556122ca13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119367#discussion_r612803847
X-GitHub-Login: SuperSandro2000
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

gpl3Only or gpl3Plus?
