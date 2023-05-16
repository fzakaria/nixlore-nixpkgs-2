From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-fprintd: init at unstable-20230130
Date: Tue, 16 May 2023 20:18:03 +0000
Message-ID: <226519.rc1195652160@nixpkgs.nixlore.dev>
In-Reply-To: <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
References: <226519@nixpkgs.nixlore.dev> <226519.patch.7b301d1f3301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226519#discussion_r1195652160
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/lock-fprintd.nix b/pkgs/applications/window-managers/sway/lock-fprintd.nix
> @@ -0,0 +1,80 @@
> [...]
> +  strictDeps = true;
> +  depsBuildBuild = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    glib
> +    meson
> +    ninja
> +    pkg-config

```suggestion
```

I just noticed I had `pkg-config` in my derivation twice for some reason...
