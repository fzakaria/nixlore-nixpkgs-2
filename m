From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl-gsync-demo: init at 2020-12-27
Date: Wed, 22 Sep 2021 20:38:57 +0000
Message-ID: <107730.rc714293215@nixpkgs.nixlore.dev>
In-Reply-To: <107730.patch.2f49e7148b21@nixpkgs.nixlore.dev>
References: <107730@nixpkgs.nixlore.dev> <107730.patch.2f49e7148b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107730#discussion_r714293215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gl-gsync-demo/default.nix b/pkgs/games/gl-gsync-demo/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription = ''
> +      The demo simply draws a vertical bar moving accross the screen at constant speed, but deliberately rendered at a variable frame rate.
> +
> +      The min and max frame rates can be manually changed at runtime, by step of 10 fps and with a min of 10 fps.
> +
> +      The demo also allows to toggle V-Sync on/off.
> +    '';
> +    inherit (src.meta) homepage;

```suggestion
    homepage = "https://github.com/dahenry/gl-gsync-demo";
```
my clipboard can't do nix eval.
