From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 13:45:51 +0000
Message-ID: <153987.rc780670398@nixpkgs.nixlore.dev>
In-Reply-To: <153987.rc780667315@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.rc780667315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780670398
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -0,0 +1,77 @@
> [...]
> +    maintainers types mkEnableOption mkOption mkIf
> +    literalExpression escapeShellArg escapeShellArgs;
> +  cfg = config.services.mtr-exporter;
> +in {
> +  options = {
> +    services = {
> +      mtr-exporter = {
> +        enable = mkEnableOption "a Prometheus exporter for MTR.";

And I assume `mkOption` doesn't? That's kinda inconsistent.
