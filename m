From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 03 May 2022 15:35:26 +0000
Message-ID: <161788.rc863910604@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc863907830@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc863907830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r863910604
X-GitHub-Login: vlinkz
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

I'll add cc0 to calamares as well
