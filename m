From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Wed, 26 May 2021 07:17:14 +0000
Message-ID: <124055.rc639461367@nixpkgs.nixlore.dev>
In-Reply-To: <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.patch.885512d693d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r639461367
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +            Path to the UNIX domain-socket to communicate with <package>postgres</package>.
> +          '';
> +        };
> +      };
> +    };
> +
> +    server = {
> +      disableRegistration = mkOption {

Is this the upstream option naming? I generally prefer positive names (e.g. `allowRegistration` or `enableRegistration`) because less negation means less cognitive overhead.

EDIT: I see it is the upstream naming. I'd prefer a positive name, but am unsure whether that's worth deviating from upstream.
