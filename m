From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: init at 2021.07.21
Date: Mon, 26 Jul 2021 14:33:53 +0000
Message-ID: <131110.rc676662462@nixpkgs.nixlore.dev>
In-Reply-To: <131110.patch.e40ceba3fc17@nixpkgs.nixlore.dev>
References: <131110@nixpkgs.nixlore.dev> <131110.patch.e40ceba3fc17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131110#discussion_r676662462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yt-dlp/default.nix b/pkgs/tools/misc/yt-dlp/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +      youtube-dl is a small, Python-based command-line program
> +      to download videos from YouTube.com and a few more sites.
> +      youtube-dl is released to the public domain, which means
> +      you can modify it, redistribute it or use it however you like.
> +    '';
> +    license = licenses.publicDomain;
> +    platforms = with platforms; linux ++ darwin;

```suggestion
```
defaults to pythons.
