From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: init at unstable-2021-04-25
Date: Tue, 27 Apr 2021 12:08:10 +0000
Message-ID: <120618.rc621145134@nixpkgs.nixlore.dev>
In-Reply-To: <120618.patch.1fd6bf6a01c9@nixpkgs.nixlore.dev>
References: <120618@nixpkgs.nixlore.dev> <120618.patch.1fd6bf6a01c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120618#discussion_r621145134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/punes/default.nix b/pkgs/misc/emulators/punes/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "Qt-based Nintendo Entertaiment System emulator and NSF/NSFe Music Player";
> +    homepage = "https://github.com/punesemu/puNES";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    platforms = with platforms; linux ++ freebsd ++ openbsd ++ windows;

```suggestion
    platforms = with platforms; unix ++ windows;
```
