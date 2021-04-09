From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyezviz: init at 0.1.8.7
Date: Fri, 09 Apr 2021 19:48:45 +0000
Message-ID: <118920.rc610870058@nixpkgs.nixlore.dev>
In-Reply-To: <118920.patch.cb564f152624@nixpkgs.nixlore.dev>
References: <118920@nixpkgs.nixlore.dev> <118920.patch.cb564f152624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118920#discussion_r610870058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -238,7 +238,7 @@
>      "eufy" = ps: with ps; [ ]; # missing inputs: lakeside
>      "everlights" = ps: with ps; [ pyeverlights ];
>      "evohome" = ps: with ps; [ evohome-async ];
> -    "ezviz" = ps: with ps; [ ]; # missing inputs: pyezviz
> +    "ezviz" = ps: with ps; [ pyezviz ];

Can we enable new tests in home-assistant?
