From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GNOME polishing from Q.A findings
Date: Sat, 24 Oct 2020 00:43:42 +0000
Message-ID: <101516.rc511215763@nixpkgs.nixlore.dev>
In-Reply-To: <101516.patch.d89deddd5d80@nixpkgs.nixlore.dev>
References: <101516@nixpkgs.nixlore.dev> <101516.patch.d89deddd5d80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101516#discussion_r511215763
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -15,6 +15,17 @@ in {
>    options = {
>      services.flatpak = {
>        enable = mkEnableOption "flatpak";
> +
> +      guiPackages = mkOption {
> +        type = types.listOf types.package;

Perhaps this should be internal. We might want to drop it when we finish the Nix PackageKit support.
