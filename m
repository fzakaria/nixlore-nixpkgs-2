From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/aaaaxy: init
Date: Wed, 12 Apr 2023 14:43:08 +0000
Message-ID: <225222.rc1164242383@nixpkgs.nixlore.dev>
In-Reply-To: <225222.patch.6032e0050429@nixpkgs.nixlore.dev>
References: <225222@nixpkgs.nixlore.dev> <225222.patch.6032e0050429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225222#discussion_r1164242383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/aaaaxy/default.nix b/pkgs/games/aaaaxy/default.nix
> @@ -40,11 +41,17 @@ buildGoModule rec {
>      pkg-config
>    ];
>  
> +  outputs = [ "out" "testing_infra" ];

```suggestion
  outputs = [ "out" "tests" ];
```
