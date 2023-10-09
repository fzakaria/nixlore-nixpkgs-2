From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.4.2 -> 4.4.3
Date: Mon, 09 Oct 2023 09:50:51 +0000
Message-ID: <259899.rc1350086848@nixpkgs.nixlore.dev>
In-Reply-To: <259899.patch.f04ac6e5185c@nixpkgs.nixlore.dev>
References: <259899@nixpkgs.nixlore.dev> <259899.patch.f04ac6e5185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259899#discussion_r1350086848
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -56,36 +53,34 @@ buildNpmPackage rec {
> [...]
> -    })
> -  ];
> +  desktopItems = makeDesktopItem {
> +    name = "webcord";
> +    exec = "webcord";
> +    icon = "webcord";
> +    desktopName = "WebCord";
> +    comment = "A Discord and SpaceBar electron-based client implemented without Discord API";

Is there a reason why it was changed from `meta.description` to the same string repeated?
