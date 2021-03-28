From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseeffects: 5.0.0 -> 5.0.2
Date: Sun, 28 Mar 2021 22:17:21 +0000
Message-ID: <117913.rc602940882@nixpkgs.nixlore.dev>
In-Reply-To: <117913.patch.c371cdee249a@nixpkgs.nixlore.dev>
References: <117913@nixpkgs.nixlore.dev> <117913.patch.c371cdee249a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117913#discussion_r602940882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseeffects/default.nix b/pkgs/applications/audio/pulseeffects/default.nix
> @@ -45,13 +46,16 @@ let
>    ];
>  in stdenv.mkDerivation rec {
>    pname = "pulseeffects";
> -  version = "5.0.0";
> +
> +  # 5.0.3 crashes. Test carefully before updating.

```suggestion
  # 5.0.3 crashes. Test carefully before updating.
```
