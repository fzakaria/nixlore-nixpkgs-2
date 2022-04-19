From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 19:53:19 +0000
Message-ID: <169296.rc853434671@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.33775ec9a217@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.33775ec9a217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853434671
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20075,16 +20089,27 @@ with pkgs;
> [...]
> +
>    # TODO bump to 5.15 on darwin once it's not broken; see #125548
>    qt5 =        if stdenv.hostPlatform.isDarwin then qt514 else qt515;
>    libsForQt5 = if stdenv.hostPlatform.isDarwin then libsForQt514 else libsForQt515;
>  
> +  qt6 = qt63;
> +  libsForQt6 = libsForQt63;
> +

Following my comments above, these aliases aren't necessary.

```suggestion
```
