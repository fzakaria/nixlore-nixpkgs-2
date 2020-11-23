From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 11:56:23 +0000
Message-ID: <104662.rc528650806@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528650806
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
> @@ -1,7 +1,7 @@
>  { fetchurl, bitwig-studio1, pulseaudio, xorg }:
>  
>  bitwig-studio1.overrideAttrs (oldAttrs: rec {
> -  name = "bitwig-studio-${version}";
> +  pname = "bitwig-studio";

Should we replace the url below with `https://downloads.bitwig.com/stable/${version}/{pname}-${version}.deb`
