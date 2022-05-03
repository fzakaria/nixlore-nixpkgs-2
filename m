From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 03 May 2022 15:32:26 +0000
Message-ID: <161788.rc863907830@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.7481fa9135ab@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.7481fa9135ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r863907830
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares-nixos-extensions/default.nix b/pkgs/tools/misc/calamares-nixos-extensions/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp -r branding $out/share/calamares/
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Calamares modules for NixOS";
> +    homepage = "https://github.com/NixOS/calamares-nixos-extensions";
> +    license = with licenses; [ gpl3Plus bsd2 ];

```suggestion
    license = with licenses; [ gpl3Plus bsd2 cc-by-40 cc-by-sa-40 cc0 ];
```
To be in sync with https://github.com/NixOS/calamares-nixos-extensions/tree/calamares/LICENSES.
