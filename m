From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: Refactor, add myself as maintainer
Date: Sun, 03 Dec 2023 18:56:35 +0000
Message-ID: <246544.rc1413182201@nixpkgs.nixlore.dev>
In-Reply-To: <246544.patch.fc71fbb84b7d@nixpkgs.nixlore.dev>
References: <246544@nixpkgs.nixlore.dev> <246544.patch.fc71fbb84b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246544#discussion_r1413182201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sunvox/default.nix b/pkgs/applications/audio/sunvox/default.nix
> @@ -1,49 +1,88 @@
> [...]
> +    runHook postInstall
>    '';
>  
>    meta = with lib; {
>      description = "Small, fast and powerful modular synthesizer with pattern-based sequencer";
>      license = licenses.unfreeRedistributable;
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      homepage = "http://www.warmplace.ru/soft/sunvox/";

```suggestion
    homepage = "https://www.warmplace.ru/soft/sunvox/";
```
