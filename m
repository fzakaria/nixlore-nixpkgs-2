From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 19 Oct 2023 14:02:58 +0000
Message-ID: <258558.rc1365601937@nixpkgs.nixlore.dev>
In-Reply-To: <258558.rc1364123690@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.rc1364123690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1365601937
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,158 @@
> [...]
> +in {
> +  options.services.c2FmZQ-server = {
> +    enable = mkEnableOption "c2FmZQ-server";
> +
> +    database = mkOption {
> +      type = types.str;
> +      default = "%S/c2FmZQ-server/data";
> +      description = "Use the database in `DIR`";

This i regard as a point of improvement :)
