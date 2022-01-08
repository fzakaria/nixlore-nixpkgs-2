From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 11:39:48 +0000
Message-ID: <153987.rc780660813@nixpkgs.nixlore.dev>
In-Reply-To: <153987.r847148087@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.r847148087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780660813
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter/mtr-exporter.nix
> @@ -0,0 +1,75 @@
> [...]
> +  inherit (lib) types mkEnableOption mkOption mkIf concatStringsSep;
> +  cfg = config.services.mtr-exporter;
> +in {
> +  options = {
> +    services = {
> +      mtr-exporter = {
> +        enable =
> +          mkEnableOption "Enabel a fast and simple webserver for your files.";

```suggestion
        enable = mkEnableOption "a fast and simple webserver for your files";
```
`mkEnableOption` adds a `Whether to enable [...].` around the text you give it.
