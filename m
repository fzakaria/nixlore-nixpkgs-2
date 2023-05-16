From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fprintd: init at unstable-20230130
Date: Tue, 16 May 2023 20:19:58 +0000
Message-ID: <226519.rc1195654484@nixpkgs.nixlore.dev>
In-Reply-To: <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
References: <226519@nixpkgs.nixlore.dev> <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226519#discussion_r1195654484
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31265,6 +31265,7 @@ with pkgs;
>    swayidle = callPackage ../applications/window-managers/sway/idle.nix { };
>    swaylock = callPackage ../applications/window-managers/sway/lock.nix { };
>    swayosd = callPackage ../applications/window-managers/sway/osd.nix { };
> +  swaylock-fprintd = callPackage ../applications/window-managers/sway/lock-fprintd.nix { };

```suggestion
  swaylock-fprintd = callPackage ../applications/window-managers/sway/lock-fprintd.nix { };
  swayosd = callPackage ../applications/window-managers/sway/osd.nix { };
```

Sort
