From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: 1.20.3.3483 -> 1.20.5.3600
Date: Tue, 17 Nov 2020 20:58:53 +0000
Message-ID: <103917.rc525520341@nixpkgs.nixlore.dev>
In-Reply-To: <103917.patch.253650f6d0d3@nixpkgs.nixlore.dev>
References: <103917@nixpkgs.nixlore.dev> <103917.patch.253650f6d0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103917#discussion_r525520341
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/plex/raw.nix b/pkgs/servers/plex/raw.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "1.20.4.3517-ab5e1197c";
>    pname = "plexmediaserver";
>  
>    # Fetch the source
>    src = fetchurl {
>      url = "https://downloads.plex.tv/plex-media-server-new/${version}/redhat/plexmediaserver-${version}.x86_64.rpm";
> -    sha256 = "0b05mxmvjn2sr0aqy8s2c41gz0vlpmwjwx42jpqddk3qzidvwkbd";
> +    sha256 = "0sw33xy7v2vdg8w099813x8gmdkmfa3j9pfwkc8si9gi238l5rpq";

```suggestion
    sha256 = "0vqsmmgqcvvhxiqaw87qz9fdisyf9smp6ab069dz3nq39x7n9na0";
```
