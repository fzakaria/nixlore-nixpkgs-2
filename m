From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nflz: init at 1.0.2
Date: Sat, 18 Feb 2023 02:58:25 +0000
Message-ID: <216867.rc1110532595@nixpkgs.nixlore.dev>
In-Reply-To: <216867.patch.c4a002263cb0@nixpkgs.nixlore.dev>
References: <216867@nixpkgs.nixlore.dev> <216867.patch.c4a002263cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216867#discussion_r1110532595
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/nflz/default.nix b/pkgs/misc/nflz/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      NFLZ stands for Numbered Files Leading Zeros.
> +
> +      This library helps you to manage files inside your file system that
> +      belong to a set of ordered files. An example are photos from a camera.
> +    '';
> +    homepage = "https://github.com/phip1611/nflz";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ phip1611 ];

```suggestion
    license = with lib.licenses; [ mit ];
    maintainers = with lib.maintainers; [ phip1611 ];
```
