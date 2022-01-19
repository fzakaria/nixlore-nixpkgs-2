From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_5: init at 5.0
Date: Wed, 19 Jan 2022 19:58:40 +0000
Message-ID: <155484.rc788092293@nixpkgs.nixlore.dev>
In-Reply-To: <155484.patch.874e4567172f@nixpkgs.nixlore.dev>
References: <155484@nixpkgs.nixlore.dev> <155484.patch.874e4567172f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155484#discussion_r788092293
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16363,12 +16363,15 @@ with pkgs;
> [...]
> +  };
>  
>    # Aliases
>    ffmpeg_3 = ffmpeg_3_4;
>    # Please make sure this is updated to the latest version on the next major
>    # update to ffmpeg
> -  ffmpeg = ffmpeg_4;
> +  ffmpeg = ffmpeg_5;

this is going to cause mass rebuilds. To just get "ffmpeg_5" into nixpkgs, you could skip the default bump and just expose the new top-level attr.
