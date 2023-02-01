From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Wed, 01 Feb 2023 17:13:20 +0000
Message-ID: <210307.rc1093513590@nixpkgs.nixlore.dev>
In-Reply-To: <210307.patch.b12ca265772f@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev> <210307.patch.b12ca265772f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1093513590
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash-bin.nix b/nixos/modules/services/misc/stash-bin.nix
> @@ -0,0 +1,117 @@
> [...]
> +      description = mdDoc "Needed in some cases when you use a reverse proxy.";
> +    };
> +
> +    dataDir = mkOption {
> +      type = types.path;
> +      default = "/var/lib/stash";
> +      description = mdDoc "Path where to store data files.";
> +    };

looks like this is no longer used (StateDirectory does all the work)
