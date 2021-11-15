From: "matyklug18" <matyklug18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Mon, 15 Nov 2021 02:05:19 +0000
Message-ID: <145778.rc748960439@nixpkgs.nixlore.dev>
In-Reply-To: <145778.rc748750621@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.rc748750621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r748960439
X-GitHub-Login: matyklug18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,94 @@
> [...]
> +    name = "ffmpeg-4.4.gz";
> +    sha256 = "45M5oArfpTuGONyeem9+a2bXCrfw7TEILoZ4znXrcPo=";
> +  };
> +in
>  stdenv.mkDerivation rec {
>    pname = "processing";
> -  version = "3.5.4";
> +  version = "1276-4.0b1";

I am not sure i understand. Yes, it is indeed version 4, as written in the string. The version comes from the revision in the processing/processsing4 repository, which is "1276-4.0b1". Should i change it to just `4.0b1`? Or `4.0b1-1276`? (I reuse the version string as the revision string)
