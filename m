From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 12:18:01 +0000
Message-ID: <182196.rc925536278@nixpkgs.nixlore.dev>
In-Reply-To: <182196.rc925498118@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.rc925498118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925536278
X-GitHub-Login: SuperSandro2000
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

the string should be moved to here
