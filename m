From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.advantage_air: init at 0.2.1
Date: Sun, 10 Jan 2021 22:13:57 +0000
Message-ID: <107894.rc554630605@nixpkgs.nixlore.dev>
In-Reply-To: <107894.rc550714191@nixpkgs.nixlore.dev>
References: <107894@nixpkgs.nixlore.dev> <107894.rc550714191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107894#discussion_r554630605
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -11,7 +11,7 @@
>      "actiontec" = ps: with ps; [ ];
>      "adguard" = ps: with ps; [ adguardhome ];
>      "ads" = ps: with ps; [ pyads ];
> -    "advantage_air" = ps: with ps; [ ]; # missing inputs: advantage_air
> +    "advantage_air" = ps: with ps; [ advantage_air ];

Not sure why this was marked resolved, it was still in need of the change.

Resolved in https://github.com/NixOS/nixpkgs/pull/108982.
