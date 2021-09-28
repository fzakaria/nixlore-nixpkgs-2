From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aminal: remove
Date: Tue, 28 Sep 2021 12:13:20 +0000
Message-ID: <139747.rc717512122@nixpkgs.nixlore.dev>
In-Reply-To: <139747.patch.9154beaf68dd@nixpkgs.nixlore.dev>
References: <139747@nixpkgs.nixlore.dev> <139747.patch.9154beaf68dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139747#discussion_r717512122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -50,6 +50,7 @@ mapAliases ({
>    alsaTools = alsa-tools; # added 2021-06-10
>    alsaUtils = alsa-utils; # added 2021-06-10
>    amazon-glacier-cmd-interface = throw "amazon-glacier-cmd-interface has been removed due to it being unmaintained."; # added 2020-10-30
> +  aminal = throw ''"aminal" was renamed to "darktile".''; # added 2021-09-28

```suggestion
  aminal = throw "aminal was renamed to darktile."; # added 2021-09-28
```
