From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Mon, 17 Jul 2023 18:25:30 +0000
Message-ID: <241537.rc1265749715@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1265749715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +    mkdir -p $out/share/icons/hicolor/{256x256,48x48}/apps
> +    cp distribute/icon-256.png $out/share/icons/hicolor/256x256/apps/orange-canvas.png
> +    cp distribute/icon-48.png $out/share/icons/hicolor/48x48/apps/orange-canvas.png
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.test = buildPythonPackage {

```suggestion
    tests.unittests = buildPythonPackage {
```
