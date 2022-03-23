From: "Xe" <Xe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add openFirewall option
Date: Wed, 23 Mar 2022 01:27:54 +0000
Message-ID: <165310.rc832759464@nixpkgs.nixlore.dev>
In-Reply-To: <165310.rc832548916@nixpkgs.nixlore.dev>
References: <165310@nixpkgs.nixlore.dev> <165310.rc832548916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165310#discussion_r832759464
X-GitHub-Login: Xe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -9,6 +9,13 @@ in {
>    options.services.tailscale = {
>      enable = mkEnableOption "Tailscale client daemon";
>  
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;

```suggestion
      default = false;
```
