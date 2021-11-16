From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Tue, 16 Nov 2021 20:28:59 +0000
Message-ID: <145778.rc750637173@nixpkgs.nixlore.dev>
In-Reply-To: <145778.rc748750621@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.rc748750621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r750637173
X-GitHub-Login: sdedovic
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

Also I think we should add this as `processing4` and leave `processing` alone until Processing 4 becomes stable. And keep a `processing3` package due to many breaking changes between the two.
