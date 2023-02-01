From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] home-assistant: 2023.1.7 -> 2023.2.0
Date: Wed, 01 Feb 2023 23:24:58 +0000
Message-ID: <214070.rc1093844996@nixpkgs.nixlore.dev>
In-Reply-To: <214070.patch.d520a5af4456@nixpkgs.nixlore.dev>
References: <214070@nixpkgs.nixlore.dev> <214070.patch.d520a5af4456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214070#discussion_r1093844996
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1509,8 +1619,7 @@
>        pyhomeworks
>      ];
>      "honeywell" = ps: with ps; [
> -      somecomfort
> -    ];
> +    ]; # missing inputs: aiosomecomfort

Newly missing dependency. @dotlambda
