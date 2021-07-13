From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Tue, 13 Jul 2021 21:16:14 +0000
Message-ID: <130105.rc669116432@nixpkgs.nixlore.dev>
In-Reply-To: <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669116432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    ln -s $out/opt/${binaryName}/aether.png $out/share/pixmaps/${pname}.png
> +
> +    ln -s "${desktopItem}/share/applications" $out/share/
> +  '';
> +
> +  desktopItem = makeDesktopItem {
> +    name = pname;
> +    exec = binaryName;

```suggestion
    exec = "Aether";;
```
