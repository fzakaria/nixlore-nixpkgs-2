From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop Qt5 < 5.15
Date: Mon, 28 Nov 2022 09:50:48 +0000
Message-ID: <202661.rc1033329568@nixpkgs.nixlore.dev>
In-Reply-To: <202661.patch.06624cd934e1@nixpkgs.nixlore.dev>
References: <202661@nixpkgs.nixlore.dev> <202661.patch.06624cd934e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202661#discussion_r1033329568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -792,6 +792,9 @@ mapAliases ({
>    librsync_0_9 = throw "librsync_0_9 has been removed"; # Added 2021-07-24
>    librewolf-wayland = librewolf; # Added 2022-11-15
>    libseat = seatd; # Added 2021-06-24
> +  libsForQt512 = throw "Qt 5 versions prior to 5.15 are no longer supported upstream";  # Added 2022-11-24
> +  libsForQt514 = throw "Qt 5 versions prior to 5.15 are no longer supported upstream";  # Added 2022-11-24

```suggestion
  libsForQt512 = throw "Qt 5 versions prior to 5.15 are no longer supported upstream and have been removed.";  # Added 2022-11-24
  libsForQt514 = throw "Qt 5 versions prior to 5.15 are no longer supported upstream and have been removed.";  # Added 2022-11-24
```

just to make it clear why the error appears
