From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] witness: init at 0.1.1
Date: Mon, 07 Feb 2022 04:20:30 +0000
Message-ID: <158438.rc800305990@nixpkgs.nixlore.dev>
In-Reply-To: <158438.patch.6df6f276a36d@nixpkgs.nixlore.dev>
References: <158438@nixpkgs.nixlore.dev> <158438.patch.6df6f276a36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158438#discussion_r800305990
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10851,6 +10851,10 @@ with pkgs;
>      SDL = SDL_sixel;
>    };
>  
> +  witness = callPackage ../tools/security/witness {
> +    buildGoModule = buildGo117Module;
> +  };

`1.17` has recently been made the default.
```suggestion
  witness = callPackage ../tools/security/witness { };
```
