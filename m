From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Tue, 01 Dec 2020 17:19:43 +0000
Message-ID: <91724.rc533586004@nixpkgs.nixlore.dev>
In-Reply-To: <91724.patch.9712bbdf7454@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.patch.9712bbdf7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r533586004
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -28,6 +30,16 @@ let
>      , extraNativeMessagingHosts ? []
>      , gdkWayland ? false
>      , cfg ? config.${browserName} or {}
> +
> +    ## Following options are needed for extra prefs & policies
> +    # For more information about anti tracking (german website)
> +    # vist https://wiki.kairaven.de/open/app/firefo

```suggestion
    # visit https://wiki.kairaven.de/open/app/firefox
```
