From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compass: regenerate gem files
Date: Mon, 22 Nov 2021 15:42:45 +0000
Message-ID: <143468.rc754400606@nixpkgs.nixlore.dev>
In-Reply-To: <143468.patch.94bca2ca9386@nixpkgs.nixlore.dev>
References: <143468@nixpkgs.nixlore.dev> <143468.patch.94bca2ca9386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143468#discussion_r754400606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/compass/Gemfile.lock b/pkgs/development/tools/compass/Gemfile.lock
> @@ -14,18 +17,18 @@ GEM
> [...]
> +    rb-fsevent (0.11.0)
> +    rb-inotify (0.10.1)
>        ffi (~> 1.0)
>      sass (3.4.25)
> 
>  PLATFORMS
> -  ruby
> +  x86_64-linux

This will break other platforms.
