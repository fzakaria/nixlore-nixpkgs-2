From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] soundux: init at 0.2.7
Date: Sat, 09 Apr 2022 19:12:10 +0000
Message-ID: <160181.rc846670906@nixpkgs.nixlore.dev>
In-Reply-To: <160181.patch.f085d17a21ba@nixpkgs.nixlore.dev>
References: <160181@nixpkgs.nixlore.dev> <160181.patch.f085d17a21ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160181#discussion_r846670906
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  dontWrapGApps = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/opt $out/bin
> +    cp -r dist soundux-${version} $out/opt
> +  '';
> +

Would you please add `desktopItem` attribute here (check [discord package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/discord/linux.nix#L97-L105) for example)
