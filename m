From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] treewide: Qt5.X -> Qt5.15 (when possible)
Date: Wed, 11 Nov 2020 04:19:51 +0000
Message-ID: <102840.rc521102768@nixpkgs.nixlore.dev>
In-Reply-To: <102840.patch.8b0dee1dc67e@nixpkgs.nixlore.dev>
References: <102840@nixpkgs.nixlore.dev> <102840.patch.8b0dee1dc67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102840#discussion_r521102768
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13199,7 +13199,7 @@ in
>    hidapi = callPackage ../development/libraries/hidapi {
>      # TODO: remove once `udev` is `systemdMinimal` everywhere.
>      udev = systemdMinimal;
> -  };
> +  }

```suggestion
  };
```
to fix ofborg
