From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Tue, 20 Jun 2023 12:27:08 +0000
Message-ID: <237824.rc1235191748@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1235171299@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1235171299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1235191748
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole-client.nix b/nixos/modules/services/web-apps/guacamole-client.nix
> @@ -0,0 +1,60 @@
> [...]
> +in
> +{
> +  options = {
> +    services.guacamole-client = {
> +      enable = lib.mkEnableOption (lib.mdDoc "Apache Guacamole Client (Tomcat)");
> +      package = lib.mkPackageOptionMD pkgs "guacamole-client" { };
> +
> +      guacamoleProperties = lib.mkOption {

Will provide the fix in the evening.
