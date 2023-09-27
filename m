From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atlauncher: 3.4.30.0 -> 3.4.34.0
Date: Wed, 27 Sep 2023 05:12:49 +0000
Message-ID: <257299.rc1338051644@nixpkgs.nixlore.dev>
In-Reply-To: <257299.rc1337050584@nixpkgs.nixlore.dev>
References: <257299@nixpkgs.nixlore.dev> <257299.rc1337050584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257299#discussion_r1338051644
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
> @@ -2,11 +2,16 @@
> [...]
>    src = fetchurl {
>      url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
> -    hash = "sha256-eSb+qH/ZoPpeOyIuoJsEpecG7uUyh0vkqZzNuxriRuI=";
> +    hash = "sha256-gHUYZaxADchikoCmAfqFjVbMYhhiwg2BZKctmww1Mlw=";
> +  };
> +
> +  icon = fetchurl {
> +    url = "https://avatars.githubusercontent.com/u/7068667";

Hmm, I'll try to find a stable URL for this.
