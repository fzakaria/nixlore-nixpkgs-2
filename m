From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sharing: init at 1.2.2
Date: Mon, 06 Feb 2023 06:33:09 +0000
Message-ID: <209632.rc1096988746@nixpkgs.nixlore.dev>
In-Reply-To: <209632.rc1096818328@nixpkgs.nixlore.dev>
References: <209632@nixpkgs.nixlore.dev> <209632.rc1096818328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209632#discussion_r1096988746
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sharing.nix b/nixos/modules/programs/sharing.nix
> @@ -0,0 +1,19 @@
> [...]
> +with lib;
> +{
> +  options.programs.sharing = {
> +    enable = mkEnableOption (lib.mdDoc ''
> +      sharing, a CLI tool for sharing files.
> +
> +      Note that it will opens the 7478 port for TCP in the firewall, which is needed for it to function properly.
> +    '');

I would like to ask how I should preview the generated manual
