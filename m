From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Tue, 16 Nov 2021 20:36:11 +0000
Message-ID: <145778.rc750641851@nixpkgs.nixlore.dev>
In-Reply-To: <145778.rc748750621@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.rc748750621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r750641851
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

Also, there is an alias `processing3` to `processing`, that may need to be updated if the `processing` package is for Processing 4.

Here: [aliases.nix#L616](https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/top-level/aliases.nix#L616)
