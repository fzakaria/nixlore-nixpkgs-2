From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/invoiceplane: Init module and package for InvoicePlane at 1.5.11
Date: Tue, 23 Nov 2021 13:42:26 +0000
Message-ID: <146909.rc755133922@nixpkgs.nixlore.dev>
In-Reply-To: <146909.rc753857625@nixpkgs.nixlore.dev>
References: <146909@nixpkgs.nixlore.dev> <146909.rc753857625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146909#discussion_r755133922
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -0,0 +1,206 @@
> [...]
> +
> +  siteOpts = { lib, name, ... }:
> +    {
> +      options = {
> +
> +        enable = mkEnableOption "InvoicePlane web application.";
> +
> +        package = mkOption {

Hm isn't this `package` option useful if I want to use a custom overlay package instead of the unmodified `invoiceplane` package?
