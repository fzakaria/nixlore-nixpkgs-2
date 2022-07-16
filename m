From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangareader: init at 2.0.4
Date: Sat, 16 Jul 2022 10:35:12 +0000
Message-ID: <181689.rc922663898@nixpkgs.nixlore.dev>
In-Reply-To: <181689.patch.0311e1acfdec@nixpkgs.nixlore.dev>
References: <181689@nixpkgs.nixlore.dev> <181689.patch.0311e1acfdec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181689#discussion_r922663898
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mangareader/default.nix b/pkgs/applications/graphics/mangareader/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "sha256-ow1EjT7WKEs9IKbRvh95ffMv8lVVgSsOWAx6iF8/D0w=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +    qt5.wrapQtAppsHook

```suggestion
    wrapQtAppsHook
```
