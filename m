From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mouse-m908: init at 3.3
Date: Sat, 01 Jul 2023 14:26:58 +0000
Message-ID: <197661.rc1248860615@nixpkgs.nixlore.dev>
In-Reply-To: <197661.patch.1c0c971b25ea@nixpkgs.nixlore.dev>
References: <197661@nixpkgs.nixlore.dev> <197661.patch.1c0c971b25ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197661#discussion_r1248860615
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mouse-m908/default.nix b/pkgs/tools/misc/mouse-m908/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "sha256-jat5K7P3Z5R1L5jI4pilNFU7q0xtRxwd4oXMYRW0mUU=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config cmake ];
> +  buildInputs = [ libusb1 ];
> +
> +  meta = with lib; {
> +    description = "An application to configure Redragon mice.";

```suggestion
    description = "An application to configure Redragon mice";
```
in nixpkgs we don't have dots in the end of descriptions.
