From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] I2p: 2.1.0 -> 2.2.0
Date: Sun, 09 Apr 2023 16:57:53 +0000
Message-ID: <224443.rc1161313783@nixpkgs.nixlore.dev>
In-Reply-To: <224443@nixpkgs.nixlore.dev>
References: <224443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224443#discussion_r1161313783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
> @@ -99,6 +99,13 @@
> [...]
>    ];
>  
> +  # I2P
> +  i2p = [
> +    "https://download.i2p2.de/releases/"
> +    "https://files.i2p-projekt.de/"
> +    "https://download.i2p2.no/releases/"
> +  ];

If this is just used by one download we can also use urls there instead.
