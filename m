From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password-gui: 8.0.34 - 8.1.1
Date: Thu, 15 Jul 2021 17:10:01 +0000
Message-ID: <130270.rc670659163@nixpkgs.nixlore.dev>
In-Reply-To: <130270.patch.e11d71055a8a@nixpkgs.nixlore.dev>
References: <130270@nixpkgs.nixlore.dev> <130270.patch.e11d71055a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130270#discussion_r670659163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -95,19 +99,23 @@ stdenv.mkDerivation rec {
> [...]
> +        --prefix PATH : ${xdg-utils}/bin \
> +        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ udev ]}
>  
>        runHook postInstall
>      '';
>  
> -  passthru.updateScript = ./update.sh;
> +    passthru.updateScript = ./update.sh;

```suggestion
  passthru.updateScript = ./update.sh;
```
2 spaces is right.
