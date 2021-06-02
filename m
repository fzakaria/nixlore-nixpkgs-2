From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyroon: init at 0.0.37
Date: Wed, 02 Jun 2021 22:52:55 +0000
Message-ID: <124704.rc644370291@nixpkgs.nixlore.dev>
In-Reply-To: <124704.patch.bd7310f04903@nixpkgs.nixlore.dev>
References: <124704@nixpkgs.nixlore.dev> <124704.patch.bd7310f04903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124704#discussion_r644370291
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -701,7 +701,7 @@
>      "rocketchat" = ps: with ps; [ ]; # missing inputs: rocketchat-API
>      "roku" = ps: with ps; [ rokuecp ];
>      "roomba" = ps: with ps; [ roombapy ];
> -    "roon" = ps: with ps; [ ]; # missing inputs: roonapi
> +    "roon" = ps: with ps; [ pyroon ];

Did you set that value manually? Because it is wrong.
