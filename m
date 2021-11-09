From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pynut2: init at 2.1.2
Date: Tue, 09 Nov 2021 16:08:14 +0000
Message-ID: <145204.rc745771609@nixpkgs.nixlore.dev>
In-Reply-To: <145204.patch.43d6dbd4880b@nixpkgs.nixlore.dev>
References: <145204@nixpkgs.nixlore.dev> <145204.patch.43d6dbd4880b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145204#discussion_r745771609
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -590,7 +590,7 @@
>      "nuki" = ps: with ps; [ pynuki ];
>      "numato" = ps: with ps; [ ]; # missing inputs: numato-gpio
>      "number" = ps: with ps; [ ];
> -    "nut" = ps: with ps; [ ]; # missing inputs: pynut2
> +    "nut" = ps: with ps; [ pynut2 ];

this should probably be a separate commit from the package addition
