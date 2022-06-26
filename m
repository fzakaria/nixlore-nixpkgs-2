From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] healthchecks: init at 2.2.1
Date: Sun, 26 Jun 2022 09:12:27 +0000
Message-ID: <175919.rc906782591@nixpkgs.nixlore.dev>
In-Reply-To: <175919.rc906713307@nixpkgs.nixlore.dev>
References: <175919@nixpkgs.nixlore.dev> <175919.rc906713307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175919#discussion_r906782591
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -0,0 +1,202 @@
> [...]
> +      };
> +
> +    users.users.healthchecks = {
> +      isSystemUser = true;
> +      group = "healthchecks";
> +    };
> +    users.groups.healthchecks = { };
> +  };

I've made them configurable, hope that works?
