From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] init at 2.0.0 Fuchsia Pop
Date: Mon, 13 Mar 2023 18:42:03 +0000
Message-ID: <221034.rc1134474917@nixpkgs.nixlore.dev>
In-Reply-To: <221034.r1337726209@nixpkgs.nixlore.dev>
References: <221034@nixpkgs.nixlore.dev> <221034.r1337726209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221034#discussion_r1134474917
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cursor/fuchsia-pop/default.nix b/pkgs/desktops/cursor/fuchsia-pop/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +  runHook preInstall
> +  mkdir -p $out/share/icons
> +  cp -r ./Fuchsia-Pop* $out/share/icons
> +  runHook postInstall
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/icons
    cp -r ./Fuchsia-Pop* $out/share/icons
    runHook postInstall
  '';
```
Formatting
