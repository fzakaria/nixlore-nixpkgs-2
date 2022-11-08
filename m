From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litebrowser, litehtml: init
Date: Tue, 08 Nov 2022 08:24:08 +0000
Message-ID: <200051.rc1016277222@nixpkgs.nixlore.dev>
In-Reply-To: <200051.patch.5606ae7a27a2@nixpkgs.nixlore.dev>
References: <200051@nixpkgs.nixlore.dev> <200051.patch.5606ae7a27a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200051#discussion_r1016277222
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/litehtml/default.nix b/pkgs/development/libraries/litehtml/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    "-DEXTERNAL_GUMBO=ON"
> +  ];
> +
> +  meta = with lib; {
> +    dscription = "Fast and lightweight HTML/CSS rendering engine";

```suggestion
    description = "Fast and lightweight HTML/CSS rendering engine";
```
