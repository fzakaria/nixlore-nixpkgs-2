From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 17:25:51 +0000
Message-ID: <123287.rc642105269@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.5173689a886d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642105269
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arcan/default.nix b/pkgs/development/libraries/arcan/default.nix
> @@ -0,0 +1,189 @@
> [...]
> +      rev = "1c7302c580964fee9ee9e1d89ff56d24f934bdef"; # master
> +      sha256 = "0dcxcnqjkyyqdr2yk84mprvkncy5g172kfs6vc4zrkklsbkr8yi2";
> +    };
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = name;
> +

```suggestion
```

No need for extra whitespace here.
