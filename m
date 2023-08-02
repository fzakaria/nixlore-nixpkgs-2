From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vdrPlugins: update 2023-07
Date: Wed, 02 Aug 2023 09:58:17 +0000
Message-ID: <246036.rc1281683361@nixpkgs.nixlore.dev>
In-Reply-To: <246036.patch.eca1f7bd56ed@nixpkgs.nixlore.dev>
References: <246036@nixpkgs.nixlore.dev> <246036.patch.eca1f7bd56ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246036#discussion_r1281683361
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/markad/default.nix b/pkgs/applications/video/vdr/markad/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "VDRDIR=${vdr.dev}/lib/pkgconfig"
> +  ];
> +
> +  installFlags = buildFlags;
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;
> +    description = "MarkAd marks advertisements in VDR recordings.";

```suggestion
    description = "Plugin for VDR that marks advertisements";
```
