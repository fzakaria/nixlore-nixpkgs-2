From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rectangle: init at 0.59
Date: Thu, 06 Oct 2022 11:09:02 +0000
Message-ID: <194681.rc988898837@nixpkgs.nixlore.dev>
In-Reply-To: <194681.patch.678fff861674@nixpkgs.nixlore.dev>
References: <194681@nixpkgs.nixlore.dev> <194681.patch.678fff861674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194681#discussion_r988898837
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/rectangle/default.nix b/pkgs/os-specific/darwin/rectangle/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/Applications/Rectangle.app
> +    cp -R . $out/Applications/Rectangle.app
> +  '';
> +
> +  meta = with lib; {
> +    description = "Move and resize windows in macOS using keyboard shortcuts or snap areas";
> +    homepage = "https://rectangleapp.com/";

```suggestion
    homepage = "https://rectangleapp.com/";
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
