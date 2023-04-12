From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/aaaaxy: init
Date: Wed, 12 Apr 2023 15:55:22 +0000
Message-ID: <225222.rc1164335806@nixpkgs.nixlore.dev>
In-Reply-To: <225222.rc1164242383@nixpkgs.nixlore.dev>
References: <225222@nixpkgs.nixlore.dev> <225222.rc1164242383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225222#discussion_r1164335806
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/aaaaxy/default.nix b/pkgs/games/aaaaxy/default.nix
> @@ -40,11 +41,17 @@ buildGoModule rec {
>      pkg-config
>    ];
>  
> +  outputs = [ "out" "testing_infra" ];

I can't name it `tests` because I already defined `passthru.tests` in the package and the two would collide. Do you have any other name suggestions?
