From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Mon, 26 Apr 2021 09:53:17 +0000
Message-ID: <106465.rc620145166@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.e2b7cfedd6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r620145166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/globalprotect-vpn.nix b/nixos/modules/services/networking/globalprotect-vpn.nix
> @@ -0,0 +1,43 @@
> [...]
> +{
> +  options.services.globalprotect = {
> +    enable = mkEnableOption "globalprotect";
> +
> +    csdWrapper = mkOption {
> +      description = ''
> +        A script that will produce a Host Integrity Protection (HIP) report,
> +        as described at http://www.infradead.org/openconnect/hip.html

```suggestion
        as described at https://www.infradead.org/openconnect/hip.html
```
