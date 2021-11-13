From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Sat, 13 Nov 2021 18:22:20 +0000
Message-ID: <145778.rc748750723@nixpkgs.nixlore.dev>
In-Reply-To: <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r748750723
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,94 @@
> [...]
> +    sha256 = "vNYa4jW7QSPucGHKFWmLI2eTOnRYfmzDNzUiwmzCX28=";
> +  };
>  
> +  ffmpeg = fetchurl {
> +    url = "https://download.processing.org/ffmpeg/4.4/ffmpeg-linux-amd64.gz";
> +    name = "ffmpeg-4.4.gz";
> +    sha256 = "45M5oArfpTuGONyeem9+a2bXCrfw7TEILoZ4znXrcPo=";
> +  };

is that their own fork of ffmpeg? if its just a normal ffmpeg, add ffmpeg to arguments and copy `ffmpeg.src`
