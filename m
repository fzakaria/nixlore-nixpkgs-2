From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] godot: 3.2.2 -> 3.3.2
Date: Sat, 29 May 2021 21:11:09 +0000
Message-ID: <123126.rc641984668@nixpkgs.nixlore.dev>
In-Reply-To: <123126.patch.d788ab3a1440@nixpkgs.nixlore.dev>
References: <123126@nixpkgs.nixlore.dev> <123126.patch.d788ab3a1440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123126#discussion_r641984668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,27 +1,30 @@
> [...]
> -    sha256 = "19vrp5lhyvxbm6wjxzn28sn3i0s8j08ca7nani8l1nrhvlc8wi0v";
> +    sha256 = "0rfm6sbbwzvsn76a8aqagd7cqdzmk8qxphgl89k7y982l9a5sz50";
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
> -    scons libX11 libXcursor libXinerama libXrandr libXrender
> +    scons libudev libX11 libXcursor libXinerama libXrandr libXrender

```suggestion
    scons udev libX11 libXcursor libXinerama libXrandr libXrender
```
