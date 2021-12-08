From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add module for maddy
Date: Wed, 08 Dec 2021 01:50:08 +0000
Message-ID: <137260.rc764490494@nixpkgs.nixlore.dev>
In-Reply-To: <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
References: <137260@nixpkgs.nixlore.dev> <137260.patch.ecd88f91a0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137260#discussion_r764490494
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -0,0 +1,247 @@
> [...]
> +        ];
> +        description = ''
> +          Define list of allowed domains.
> +        '';
> +      };
> +      config = mkOption {
> +        type = with types; nullOr lines;
> +        default = defaultConfig;

How does this look in the manual? I suggest adding `defaultText` and including something simpler here, which explains specifically what the default will accomplish.
