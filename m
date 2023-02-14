From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 14 Feb 2023 09:39:54 +0000
Message-ID: <216230.rc1105537710@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1105537710
X-GitHub-Login: pennae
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

this large example should probably be split up into individual examples on each suboption, a description of why the options are laid out like this and what each `instances` entry does, and possible a short manual chapter with an explanation of this large example if it's not helpful to look at each option in isolation.

is it very common to have multiple agents running at the same time?
