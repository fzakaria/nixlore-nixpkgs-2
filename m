From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-tumblr-gdpr: 2.1 -> 2.2
Date: Sat, 12 Jun 2021 12:49:32 +0000
Message-ID: <126396.rc650389329@nixpkgs.nixlore.dev>
In-Reply-To: <126396.rc649424939@nixpkgs.nixlore.dev>
References: <126396@nixpkgs.nixlore.dev> <126396.rc649424939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126396#discussion_r650389329
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix b/pkgs/servers/tt-rss/plugin-tumblr-gdpr/default.nix
> @@ -2,19 +2,22 @@
> [...]
>    };
>  
>    installPhase = ''
> -    mkdir -p $out/tumblr_gdpr
> +    runHook preInstall
>  
> +    mkdir -p $out/tumblr_gdpr
>      cp init.php $out/tumblr_gdpr

No, that's not what the module expects.
