From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Thu, 29 Apr 2021 01:07:45 +0000
Message-ID: <120802.rc622669032@nixpkgs.nixlore.dev>
In-Reply-To: <120802.rc621072187@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.rc621072187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r622669032
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -46,71 +46,76 @@ assert alsaSupport -> (alsaLib != null);
> [...]
> +    hardeningDisable = [
> +      "bindnow"
> +      "relro"
> +    ];
>  
> -  # compat with icu61+ https://github.com/unicode-org/icu/blob/release-64-2/icu4c/readme.html#L554
> +  # compat with icu61+
> +  # https://github.com/unicode-org/icu/blob/release-64-2/icu4c/readme.html#L554

I think it is better to split this line.
