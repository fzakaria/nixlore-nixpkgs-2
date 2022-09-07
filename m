From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Wed, 07 Sep 2022 21:25:41 +0000
Message-ID: <190172.rc965313435@nixpkgs.nixlore.dev>
In-Reply-To: <190172.r1099824292@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.r1099824292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r965313435
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/freshrss/default.nix b/pkgs/servers/freshrss/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -vr * $out/
> +
> +    cp $overrideConfig $out/constants.local.php
> +  '';
> +

```suggestion
```
