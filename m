From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sat, 28 Nov 2020 17:44:38 +0000
Message-ID: <98234.rc532087243@nixpkgs.nixlore.dev>
In-Reply-To: <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.patch.903b2aa9a628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r532087243
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -0,0 +1,433 @@
> [...]
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Open ports in the firewall for the n8n web interface.";
> +    };
> +
> +    package = mkOption {

It looks like the `n8n` package has no build options and only a single version in nixpkgs: what is the value this option provides?
