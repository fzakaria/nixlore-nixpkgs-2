From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Thu, 07 Jan 2021 13:53:44 +0000
Message-ID: <91674.rc553339877@nixpkgs.nixlore.dev>
In-Reply-To: <91674.r563496793@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev> <91674.r563496793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#discussion_r553339877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix b/pkgs/applications/audio/zynaddsubfx/mruby-zest.nix
> @@ -0,0 +1,114 @@
> [...]
> +    ln -s "$out/zest" "$out/zyn-fusion"
> +    cp -a package/{font,libzest.so,schema,zest} "$out"
> +
> +    # mruby-widget-lib/src/api.c requires MainWindow.qml as part of a
> +    # sanity check, even though qml files are compiled into the binary
> +    # https://github.com/mruby-zest/mruby-zest-build/tree/3.0.5/src/mruby-widget-lib/src/api.c#L99-L116
> +    # https://github.com/mruby-zest/mruby-zest-build/tree/3.0.5/linux-pack.sh#L17-L18
> +    mkdir -p "$out/qml"

```suggestion
```
