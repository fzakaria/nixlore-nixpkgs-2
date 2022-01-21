From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: init
Date: Fri, 21 Jan 2022 13:51:41 +0000
Message-ID: <155442.rc789673846@nixpkgs.nixlore.dev>
In-Reply-To: <155442.patch.cd8681a955ee@nixpkgs.nixlore.dev>
References: <155442@nixpkgs.nixlore.dev> <155442.patch.cd8681a955ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155442#discussion_r789673846
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/optifine/generic.nix b/pkgs/tools/games/minecraft/optifine/generic.nix
> @@ -0,0 +1,43 @@
> +{ version
> +, sha256
> +, lib
> +, runCommand
> +, fetchurl
> +, makeWrapper
> +, jre }:

```suggestion
, jre
}:
```
