From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock: init
Date: Sun, 26 Jul 2020 20:01:46 +0000
Message-ID: <92507.rc460567368@nixpkgs.nixlore.dev>
In-Reply-To: <92507.rc460038625@nixpkgs.nixlore.dev>
References: <92507@nixpkgs.nixlore.dev> <92507.rc460038625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92507#discussion_r460567368
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
> @@ -0,0 +1,54 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace sponsorblock.lua \
> +      --replace "python3" "${python3}/bin/python3" \
> +      --replace 'mp.find_config_file("scripts")' "\"$out/share/mpv/scripts\""
> +  '';
> +
> +  # Usage:
> +  # pkgs.wrapMpv pkgs.mpv-unwrapped {

Amended.
