From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-ndi: 4.7.1 -> 4.9.1
Date: Thu, 08 Oct 2020 01:04:38 +0000
Message-ID: <99683.rc501392862@nixpkgs.nixlore.dev>
In-Reply-To: <99683.patch.c7bbc9b9f8fc@nixpkgs.nixlore.dev>
References: <99683@nixpkgs.nixlore.dev> <99683.patch.c7bbc9b9f8fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99683#discussion_r501392862
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/obs-ndi.nix b/pkgs/applications/video/obs-studio/obs-ndi.nix
> @@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
>    meta = with stdenv.lib; {
>      description = "Network A/V plugin for OBS Studio";
>      homepage = "https://github.com/Palakis/obs-ndi";
> -    maintainers = with maintainers; [ peti ];
> +    maintainers = with maintainers; [ peti jshcmpbll ];

Did you add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix?
