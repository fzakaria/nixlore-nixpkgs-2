From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Fri, 04 Aug 2023 14:20:18 +0000
Message-ID: <247042.rc1284485763@nixpkgs.nixlore.dev>
In-Reply-To: <247042.rc1284341340@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.rc1284341340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1284485763
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "decklink";
> +  major = "12.5";
> +  version = "${major}a15";
> +
> +  # the download is a horrible curl mess. we reuse it between the kernel module
> +  # and desktop service, since the version of the two have to match anyways.
> +  # See pkgs/tools/video/blackmagic-desktop-video/default.nix for more.
> +  src = blackmagicDesktopVideo.src;

i believe that should be possible
