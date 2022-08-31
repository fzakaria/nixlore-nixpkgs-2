From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 14:49:21 +0000
Message-ID: <188993.rc959684071@nixpkgs.nixlore.dev>
In-Reply-To: <188993.rc959681053@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.rc959681053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959684071
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -327,9 +327,9 @@ in {
>              type = mkOption {
>                type = types.enum (attrNames dispatcherTypesSubdirMap);
>                default = "basic";
> -              description = ''
> +              description = lib.mdDoc ''
>                  Dispatcher hook type. Look up the hooks described at
> -                <link xlink:href="https://developer.gnome.org/NetworkManager/stable/NetworkManager.html">https://developer.gnome.org/NetworkManager/stable/NetworkManager.html</link>
> +                [https://developer.gnome.org/NetworkManager/stable/NetworkManager.html](https://developer.gnome.org/NetworkManager/stable/NetworkManager.html)

> Why did this not convert to URL link?

because the conversion tool does not check whether the target and text are equal to shorten the generated link.
