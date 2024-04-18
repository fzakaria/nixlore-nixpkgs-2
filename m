From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Thu, 18 Apr 2024 12:00:52 +0000
Message-ID: <247118.rc1570589137@nixpkgs.nixlore.dev>
In-Reply-To: <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.patch.6d91c95fce27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1570589137
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/coturn.nix b/nixos/modules/services/networking/netbird/coturn.nix
> @@ -0,0 +1,160 @@
> [...]
> +  options.services.netbird.server.coturn = {
> +    enable = mkEnableOption "a Coturn server for Netbird, will also open the firewall on the configured range";
> +
> +    useAcmeCertificates = mkOption {
> +      type = bool;
> +      default = false;
> +      description = ''
> +        Wether to use ACME certificates corresponding to the given domain for the server.

```suggestion
        Whether to use ACME certificates corresponding to the given domain for the server.
```
