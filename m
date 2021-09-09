From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Thu, 09 Sep 2021 13:39:10 +0000
Message-ID: <136998.rc705342309@nixpkgs.nixlore.dev>
In-Reply-To: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r705342309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeBuildInputs = [ imagemagick ];
> +
> +  installPhase = ''
> +    mkdir -pv $out/bin $out/share/applications
> +    cp ${src} $out/bin/JDownloader.jar
> +    cp ${wrapper} "$out/bin/jdownloader.sh"
> +    cp "${jddesktop}/share/applications/JDownloader 2.desktop" "$out/share/applications/JDownloader 2.desktop"

```suggestion
```
Please use copyDesktopItems.
