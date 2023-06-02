From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailctl: init at 0.8.8
Date: Fri, 02 Jun 2023 17:57:42 +0000
Message-ID: <233295.rc1214660401@nixpkgs.nixlore.dev>
In-Reply-To: <233295.patch.49de589aea50@nixpkgs.nixlore.dev>
References: <233295@nixpkgs.nixlore.dev> <233295.patch.49de589aea50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233295#discussion_r1214660401
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailctl/default.nix b/pkgs/tools/networking/mailctl/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, text
> +, time
> +, twain
> +, utf8-string
> +, warp
> +, yaml
> +}:
> +mkDerivation rec {

Hi,

Since this introduces a new derivation, can you please use the `finalAttrs` pattern here ?

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Feel free to let me know if you need some assistance.
