From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Sun, 15 May 2022 16:24:39 +0000
Message-ID: <105910.rc873192628@nixpkgs.nixlore.dev>
In-Reply-To: <105910.r973193522@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.r973193522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873192628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
> @@ -13,6 +13,13 @@ case "$1" in
>      fi
>      echo "@revision@"
>      ;;
> +  --configurationRevision)

```suggestion
  --configuration-revision)
```
flags are usually this style IIRC.
