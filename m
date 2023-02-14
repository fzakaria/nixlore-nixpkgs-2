From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 14 Feb 2023 20:29:10 +0000
Message-ID: <216230.rc1106337767@nixpkgs.nixlore.dev>
In-Reply-To: <216230.rc1105537710@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.rc1105537710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1106337767
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,143 @@
> [...]
> +      };
> +    };
> +in
> +{
> +  options = {
> +    services.vault-agent.instances = mkOption {
> +      default = {};
> +      example = literalExpression ''

I don't really know if it is common but I do it at least. 
I'm guessing other would want as well then.
