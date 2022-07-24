From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rlaunch: init at 1.3.13
Date: Sun, 24 Jul 2022 15:06:04 +0000
Message-ID: <139411.rc928271976@nixpkgs.nixlore.dev>
In-Reply-To: <139411.patch.a4d82688b03b@nixpkgs.nixlore.dev>
References: <139411@nixpkgs.nixlore.dev> <139411.patch.a4d82688b03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139411#discussion_r928271976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rlaunch/default.nix b/pkgs/applications/misc/rlaunch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildInputs = [
> +    # The x11_dl crate dlopen()s these libraries,
> +    # so we have to inject them into rpath below.
> +    libX11
> +    libXft
> +    libXinerama
> +  ];
> +

```suggestion
```
