From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: 1.9.0 -> 2.0.0 | dgilman fork
Date: Thu, 22 Sep 2022 02:04:44 +0000
Message-ID: <191144.rc977120839@nixpkgs.nixlore.dev>
In-Reply-To: <191144.patch.b573215001b5@nixpkgs.nixlore.dev>
References: <191144@nixpkgs.nixlore.dev> <191144.patch.b573215001b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191144#discussion_r977120839
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -60,9 +37,9 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "ReplayGain for AAC files";
> -    homepage = "https://aacgain.altosdesign.com";
> +    homepage = "https://github.com/dgilman/aacgain";
>      license = licenses.gpl2;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

maybe `platforms.unix` should work too
