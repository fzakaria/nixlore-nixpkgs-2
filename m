From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: init at 2021.07.21
Date: Mon, 26 Jul 2021 14:33:43 +0000
Message-ID: <131110.rc676662308@nixpkgs.nixlore.dev>
In-Reply-To: <131110.patch.e40ceba3fc17@nixpkgs.nixlore.dev>
References: <131110@nixpkgs.nixlore.dev> <131110.patch.e40ceba3fc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131110#discussion_r676662308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9444,6 +9444,13 @@ in {
> [...]
>    };
>  
> +  yt-dlp = callPackage ../tools/misc/yt-dlp { };
> +
> +  yt-dlp-light = callPackage ../tools/misc/yt-dlp {
> +    ffmpegSupport = false;
> +    phantomjsSupport = false;
> +  };

Can packages use this as a lib? if not we don't need this entry at all.
