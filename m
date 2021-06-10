From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-tumblr-gdpr: 2.1 -> 2.2
Date: Thu, 10 Jun 2021 18:26:56 +0000
Message-ID: <126396.rc649424939@nixpkgs.nixlore.dev>
In-Reply-To: <126396.patch.9d92027751b0@nixpkgs.nixlore.dev>
References: <126396@nixpkgs.nixlore.dev> <126396.patch.9d92027751b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126396#discussion_r649424939
X-GitHub-Login: SuperSandro2000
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

Shouldn't this go into $out/share or something similar?
