From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tytools: init at 0.9.3
Date: Tue, 21 Sep 2021 13:54:44 +0000
Message-ID: <138799.rc713065941@nixpkgs.nixlore.dev>
In-Reply-To: <138799.patch.d9787da0b7ce@nixpkgs.nixlore.dev>
References: <138799@nixpkgs.nixlore.dev> <138799.patch.d9787da0b7ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138799#discussion_r713065941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    qtbase
> +  ];
> +
> +  meta = with lib; {
> +    description = "Collection of tools to manage Teensy boards";
> +    homepage = "https://koromix.dev/tytools";
> +    license = licenses.unlicense;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
