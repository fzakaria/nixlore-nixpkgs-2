From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: init at unstable-2023-01-07
Date: Thu, 02 Feb 2023 15:12:48 +0000
Message-ID: <214174.rc1094663173@nixpkgs.nixlore.dev>
In-Reply-To: <214174.patch.468e83f8f3ce@nixpkgs.nixlore.dev>
References: <214174@nixpkgs.nixlore.dev> <214174.patch.468e83f8f3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214174#discussion_r1094663173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/material-symbols/default.nix b/pkgs/data/fonts/material-symbols/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    install -Dm755 variablefont/*.woff2 -t $out/share/fonts/woff2
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Material Symbols icons by Google";
> +    homepage = "https://fonts.google.com/icons";

```suggestion
    homepage = "https://fonts.google.com/icons";
    downloagPage = "https://github.com/google/material-design-icons";
```
