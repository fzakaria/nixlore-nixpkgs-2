From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: init at version 2.4.0
Date: Mon, 09 Nov 2020 20:58:32 +0000
Message-ID: <103229.rc520115878@nixpkgs.nixlore.dev>
In-Reply-To: <103229.patch.660864eb6f93@nixpkgs.nixlore.dev>
References: <103229@nixpkgs.nixlore.dev> <103229.patch.660864eb6f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103229#discussion_r520115878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  inherit name src;
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/applications
> +    cp ${desktopItem}/share/applications/* $out/share/applications
> +    cp -r ${appimageContents}/usr/share/icons/ $out/share/
> +  '';
> +  meta = with lib; {

```suggestion
  '';

  meta = with lib; {
```
