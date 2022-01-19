From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_5: init at 5.0
Date: Wed, 19 Jan 2022 23:31:58 +0000
Message-ID: <155484.rc788231000@nixpkgs.nixlore.dev>
In-Reply-To: <155484.rc788092293@nixpkgs.nixlore.dev>
References: <155484@nixpkgs.nixlore.dev> <155484.rc788092293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155484#discussion_r788231000
X-GitHub-Login: vs49688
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

Yup, that's why I targeted staging. I wanted to bump it and see what broke - my laptop isn't powerful enough to rebuild everything.

I'll drop the later two commits and re-send them in another PR
