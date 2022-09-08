From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] classicube: init at 1.3.2
Date: Thu, 08 Sep 2022 20:39:10 +0000
Message-ID: <189491.rc966399939@nixpkgs.nixlore.dev>
In-Reply-To: <189491.patch.df0f1f531a40@nixpkgs.nixlore.dev>
References: <189491@nixpkgs.nixlore.dev> <189491.patch.df0f1f531a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189491#discussion_r966399939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +, dos2unix
> +, makeWrapper
> +  # build dependencies
> +, SDL2
> +, libGL
> +, curl
> +, openal
> +  # runtime dependencies

```suggestion
, dos2unix
, makeWrapper
, SDL2
, libGL
, curl
, openal
```
thats already documented below and the comments can become out of date
