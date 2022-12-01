From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netflix: init
Date: Thu, 01 Dec 2022 14:08:52 +0000
Message-ID: <156169.rc1037152623@nixpkgs.nixlore.dev>
In-Reply-To: <156169@nixpkgs.nixlore.dev>
References: <156169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156169#discussion_r1037152623
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/netflix-shortcut/default.nix b/pkgs/applications/video/netflix-shortcut/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  icon = fetchurl {
> +    url = "https://assets.nflxext.com/us/ffe/siteui/common/icons/nficon2016.png";
> +    sha256 = "sha256-c0H3uLCuPA2krqVZ78MfC1PZ253SkWZP3PfWGP2V7Yo=";
> +    meta.license = lib.licenses.unfree;
> +  };
> +  desktopName = "Netflix via Google Chrome";
> +  genericName = "A video streaming service providing films and exclusive or TV series";
> +  categories = "AudioVideo;";

```suggestion
  categories = [ "AudioVideo" ];
```
