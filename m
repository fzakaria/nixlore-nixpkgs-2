From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: split into mattermost-server and mattermost-webapp
Date: Tue, 16 Nov 2021 12:25:46 +0000
Message-ID: <142140.rc750219046@nixpkgs.nixlore.dev>
In-Reply-To: <142140.patch.4ecb5f08baae@nixpkgs.nixlore.dev>
References: <142140@nixpkgs.nixlore.dev> <142140.patch.4ecb5f08baae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142140#discussion_r750219046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/webapp/default.nix b/pkgs/servers/mattermost/webapp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out
> +    tar --strip 1 --directory $out -xf $src \
> +    mattermost/client \
> +    mattermost/i18n \
> +    mattermost/fonts \
> +    mattermost/templates \
> +    mattermost/config

```suggestion
      mattermost/client \
      mattermost/i18n \
      mattermost/fonts \
      mattermost/templates \
      mattermost/config
```
