From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sharing: init at 1.2.2
Date: Sun, 05 Feb 2023 16:30:22 +0000
Message-ID: <209632.rc1096735411@nixpkgs.nixlore.dev>
In-Reply-To: <209632.rc1096657888@nixpkgs.nixlore.dev>
References: <209632@nixpkgs.nixlore.dev> <209632.rc1096657888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209632#discussion_r1096735411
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
> +      Whether to enable sharing, a CLI tool for sharing files.
> +
> +      This opens the 7478 port for TCP in the firewall, which is needed for it to function properly.
> +    '');

Thanks for the heads up, it's really hard to notice
For more details, please check https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L92
