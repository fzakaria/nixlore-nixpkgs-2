From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Wed, 11 Oct 2023 21:50:59 +0000
Message-ID: <258812.rc1355820073@nixpkgs.nixlore.dev>
In-Reply-To: <258812.patch.b59ddb30f46b@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev> <258812.patch.b59ddb30f46b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#discussion_r1355820073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -62,14 +62,13 @@
>  , openssl
>  , rocSupport ? true
>  , roc-toolkit
> -, x11Support ? true
> +, x11Support ? true, ffado

```suggestion
, x11Support ? true
```
