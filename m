From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: init at 2021.07.21
Date: Mon, 26 Jul 2021 14:37:18 +0000
Message-ID: <131110.rc676665779@nixpkgs.nixlore.dev>
In-Reply-To: <131110.rc676662578@nixpkgs.nixlore.dev>
References: <131110@nixpkgs.nixlore.dev> <131110.rc676662578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131110#discussion_r676665779
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    in [ ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"'' ];
> +
> +  setupPyBuildFlags = [
> +    "build_lazy_extractors"
> +  ];
> +
> +  # Requires network
> +  doCheck = false;

The only purpose is processing videodata and other metadata it fetches from the internet. It's similar to youtube-dl.
