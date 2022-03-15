From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider: init at 1.3.1308
Date: Tue, 15 Mar 2022 16:15:30 +0000
Message-ID: <164066.rc827164274@nixpkgs.nixlore.dev>
In-Reply-To: <164066.patch.557c643ee63a@nixpkgs.nixlore.dev>
References: <164066@nixpkgs.nixlore.dev> <164066.patch.557c643ee63a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164066#discussion_r827164274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cider/default.nix b/pkgs/applications/audio/cider/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Exec=AppRun' 'Exec=${pname}'
> +      cp -r ${contents}/usr/share/icons $out/share
> +    '';
> +
> +  meta = with lib; {
> +    description =
> +      "A new look into listening and enjoying Apple Music in style and performance.";

```suggestion
    description = "A new look into listening and enjoying Apple Music in style and performance.";
```
