From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pineapple-pictures: init at 0.6.1
Date: Wed, 06 Jul 2022 09:08:46 +0000
Message-ID: <178583.rc914604297@nixpkgs.nixlore.dev>
In-Reply-To: <178583.patch.58d99b023d2b@nixpkgs.nixlore.dev>
References: <178583@nixpkgs.nixlore.dev> <178583.patch.58d99b023d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178583#discussion_r914604297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pineapple-pictures/default.nix b/pkgs/applications/graphics/pineapple-pictures/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [
> +    qtsvg
> +    exiv2.lib
> +  ];
> +
> +  meta = with lib; {
> +    description = "A homebrew lightweight image viewer";

```suggestion
    description = "Homebrew lightweight image viewer";
```
