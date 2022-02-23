From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Wed, 23 Feb 2022 23:39:48 +0000
Message-ID: <157907.rc813423871@nixpkgs.nixlore.dev>
In-Reply-To: <157907.rc813413362@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev> <157907.rc813413362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#discussion_r813423871
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -126,6 +139,13 @@ let
>        done
>      fi
>  
> +    declare -a graphics_share
> +    for dir in /run/opengl-driver/share/*; do

```suggestion
    for dir in /run/opengl-driver{,-32}/share/*; do
```
