From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 20:52:21 +0000
Message-ID: <89572.rc528402711@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc519470459@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc519470459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528402711
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -84,31 +71,111 @@ in
> [...]
> +              '';
> +            };
> +
> +          options = {
> +            remote-control.control-enable = mkOption {
> +              type = bool;
> +              default = false;
> +              description = "";

Instead of adding a description, I'll mark this as internal, because that's what it is.
