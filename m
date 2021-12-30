From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: init at 17.4.3
Date: Thu, 30 Dec 2021 02:35:08 +0000
Message-ID: <152113.rc776549504@nixpkgs.nixlore.dev>
In-Reply-To: <152113.rc776484201@nixpkgs.nixlore.dev>
References: <152113@nixpkgs.nixlore.dev> <152113.rc776484201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152113#discussion_r776549504
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +          USERAGENT = builtins.concatStringsSep " " [
> +            "User-Agent: Mozilla/5.0 (X11; Linux ${targetPlatform.linuxArch})"
> +            "AppleWebKit/537.36 (KHTML, like Gecko)"
> +            "Chrome/77.0.3865.75"
> +            "Safari/537.36"
> +          ];
> +
> +          REQJSON = ''

nice
