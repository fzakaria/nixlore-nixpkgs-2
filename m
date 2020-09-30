From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottom: init at 0.4.7
Date: Wed, 30 Sep 2020 04:59:14 +0000
Message-ID: <99126.rc497243425@nixpkgs.nixlore.dev>
In-Reply-To: <99126.patch.f4ede1e1ba06@nixpkgs.nixlore.dev>
References: <99126@nixpkgs.nixlore.dev> <99126.patch.f4ede1e1ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99126#discussion_r497243425
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/bottom/default.nix b/pkgs/tools/system/bottom/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "ClementTsang";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "rDcJ5XF7L13MKZ8/J4sYD+UqC+HkZvxRtDkY9IVLH50=";
> +  };
> +
> +  cargoSha256 = "XeX6QM0a628mcaptNZkKAvDnGfW5tx+aWNBpMyjz44M=";
> +

```suggestion
buildInputs = stdenv.lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.IOKit;
```
