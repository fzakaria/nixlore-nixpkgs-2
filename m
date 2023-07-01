From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamailio: init at 5.7.1
Date: Sat, 01 Jul 2023 21:09:43 +0000
Message-ID: <240944.rc1248976811@nixpkgs.nixlore.dev>
In-Reply-To: <240944.patch.cdab43d49630@nixpkgs.nixlore.dev>
References: <240944@nixpkgs.nixlore.dev> <240944.patch.cdab43d49630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240944#discussion_r1248976811
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sip/kamailio/default.nix b/pkgs/servers/sip/kamailio/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ mawis ];
> +    platforms = lib.platforms.linux;
> +  };
> +
> +  src = fetchurl {
> +    url = "https://www.kamailio.org/pub/kamailio/5.7.1/src/kamailio-${version}_src.tar.gz";
> +    sha256 = "sha256-TkrAj5ohwzJ959UvXNwaMmcIwTRowUitP9/UNQ8D1zw=";

```suggestion
    hash = "sha256-TkrAj5ohwzJ959UvXNwaMmcIwTRowUitP9/UNQ8D1zw=";
```
