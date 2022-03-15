From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borg-sans-mono: init at 0.2.0
Date: Tue, 15 Mar 2022 12:45:13 +0000
Message-ID: <164177.rc826930354@nixpkgs.nixlore.dev>
In-Reply-To: <164177.rc826749791@nixpkgs.nixlore.dev>
References: <164177@nixpkgs.nixlore.dev> <164177.rc826749791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164177#discussion_r826930354
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2381,6 +2381,8 @@ with pkgs;
>  
>    borgmatic = callPackage ../tools/backup/borgmatic { };
>  
> +  borg-sans-mono_ttf = callPackage ../data/fonts/borg-sans-mono { };

I don't know the ins-and-outs of font convention but yeah since it's only a handful.

I followed an example that puts fonts under `$out/share/fonts/ttf` rather than `$out/share/fonts/truetype` but it looks like `$out/share/fonts/truetype` is the most common
