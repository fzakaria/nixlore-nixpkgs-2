From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libretranslate: init at 1.3.11
Date: Wed, 14 Jun 2023 21:50:13 +0000
Message-ID: <228563.rc1230206065@nixpkgs.nixlore.dev>
In-Reply-To: <228563.patch.6c76b3454ae4@nixpkgs.nixlore.dev>
References: <228563@nixpkgs.nixlore.dev> <228563.patch.6c76b3454ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228563#discussion_r1230206065
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  env = {
> +    XDG_DATA_HOME = "/tmp";
> +    XDG_CACHE_HOME = "/tmp";
> +  };
> +
> +  pythonImportsCheck = [ "libretranslate" ];
> +
> +  meta = with lib; {

Add a changelog pattern, please.

https://github.com/LibreTranslate/LibreTranslate/releases/tag/v1.3.11
