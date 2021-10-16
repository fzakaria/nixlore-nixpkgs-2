From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddnet: init at 15.5.4
Date: Sat, 16 Oct 2021 16:44:10 +0000
Message-ID: <141815.rc730285555@nixpkgs.nixlore.dev>
In-Reply-To: <141815.patch.9889c07eb3c6@nixpkgs.nixlore.dev>
References: <141815@nixpkgs.nixlore.dev> <141815.patch.9889c07eb3c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141815#discussion_r730285555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ninja pkg-config ];
> +
> +  cmakeFlags =
> +    [ "-DCMAKE_BUILD_TYPE=Release"
> +      "-DAUTOUPDATE=OFF"
> +      "-GNinja"
> +    ];

```suggestion
  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Release"
    "-DAUTOUPDATE=OFF"
    "-GNinja"
  ];
```
