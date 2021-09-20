From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nesthub: init at 1.2.0
Date: Mon, 20 Sep 2021 04:23:51 +0000
Message-ID: <138592.rc711870013@nixpkgs.nixlore.dev>
In-Reply-To: <138592.rc711865183@nixpkgs.nixlore.dev>
References: <138592@nixpkgs.nixlore.dev> <138592.rc711865183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138592#discussion_r711870013
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nesthub.nix b/nixos/modules/services/misc/nesthub.nix
> @@ -0,0 +1,34 @@
> [...]
> +in {
> +  options = {
> +    services.nesthub = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable the Nesthub service.";
> +      };

https://github.com/NixOS/nixpkgs/blob/780f3cf9facc320dba8709ff4c4caf9f3f94aded/lib/options.nix#L93-L100

We probably don't need the `Whether to enable` prefix and the period if we use `mkEnableOption`.
