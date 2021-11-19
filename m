From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit (Part 1)
Date: Fri, 19 Nov 2021 23:20:56 +0000
Message-ID: <144553.rc753587754@nixpkgs.nixlore.dev>
In-Reply-To: <144553.rc753357461@nixpkgs.nixlore.dev>
References: <144553@nixpkgs.nixlore.dev> <144553.rc753357461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144553#discussion_r753587754
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-conduit.nix b/nixos/tests/matrix-conduit.nix
> @@ -0,0 +1,98 @@
> [...]
> +      services.nginx = {
> +        enable = true;
> +        virtualHosts.${name} = {
> +          enableACME = false;
> +          forceSSL = false;
> +          enableSSL = false;
> +
> +          locations."/_matrix" = {

I don't think tests are a good source of example configuration. It should be either ingrained into the module system or provided in the general documentation (manual, wiki, ...).
