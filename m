From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zafiro-icons: 1.2 -> 1.3
Date: Tue, 12 Jul 2022 18:20:51 +0000
Message-ID: <181014.rc919277937@nixpkgs.nixlore.dev>
In-Reply-To: <181014.patch.bae81d32ed10@nixpkgs.nixlore.dev>
References: <181014@nixpkgs.nixlore.dev> <181014.patch.bae81d32ed10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181014#discussion_r919277937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/zafiro-icons/default.nix b/pkgs/data/icons/zafiro-icons/default.nix
> @@ -33,19 +44,28 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +    done
>  
>      jdupes --link-soft --recurse $out/share
>  
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = gitUpdater {inherit pname version; };

```suggestion
  passthru.updateScript = gitUpdater { inherit pname version; };
```
