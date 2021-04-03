From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyturbojpeg: init at 1.4.1
Date: Sat, 03 Apr 2021 16:17:37 +0000
Message-ID: <118407.rc606681810@nixpkgs.nixlore.dev>
In-Reply-To: <118407.patch.990f2778f573@nixpkgs.nixlore.dev>
References: <118407@nixpkgs.nixlore.dev> <118407.patch.990f2778f573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118407#discussion_r606681810
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -448,7 +448,7 @@
>      "linux_battery" = ps: with ps; [ batinfo ];
>      "lirc" = ps: with ps; [ ]; # missing inputs: python-lirc
>      "litejet" = ps: with ps; [ ]; # missing inputs: pylitejet
> -    "litterrobot" = ps: with ps; [ ]; # missing inputs: pylitterbot
> +    "litterrobot" = ps: with ps; [ pylitterbot ];

Dito
