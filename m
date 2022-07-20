From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 12:57:27 +0000
Message-ID: <182196.rc925574416@nixpkgs.nixlore.dev>
In-Reply-To: <182196.rc925498118@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.rc925498118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925574416
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      ".net"
> +      "il"
> +      "assembly"
> +    ];
> +  };
> +
> +  meta = with lib; {
> +    description = description;

I was going to suggest that but it's shared with the desktop item, can it access meta.description via `rec` or no?
