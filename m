From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 04 Sep 2022 16:46:32 +0000
Message-ID: <185258.rc962341531@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.2f7aa11e634d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962341531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dolibarr/default.nix b/nixos/modules/services/web-apps/dolibarr/default.nix
> @@ -0,0 +1,237 @@
> [...]
> +  webroot = "${dolibarr}/htdocs";
> +  passwordPlaceholder = "__PLACEHOLDER_PASSWORD__";
> +  uniqueIdPlaceholder = "__PLACEHOLDER_UNIQUE_ID__";
> +in
> +with lib; {
> +  options.services.dolibarr = {
> +    enable = mkEnableOption "Dolibarr ERP &amp; CRM";
> +    preInstalled = mkEnableOption "Preinstall dolibarr"// {

```suggestion
    preInstalled = mkEnableOption "Preinstall dolibarr" // {
```
