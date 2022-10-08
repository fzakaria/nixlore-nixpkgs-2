From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Sat, 08 Oct 2022 23:36:57 +0000
Message-ID: <192671.rc990708586@nixpkgs.nixlore.dev>
In-Reply-To: <192671.rc985080398@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.rc985080398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r990708586
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,119 @@
> [...]
> +                rule = ".*";
> +                require_pass = cfg.wheelAsRoot.needsPassword;
> +              };
> +              wheel_edit_as_root = wheel_run_as_root // { type = "edit"; };
> +            } else { })
> +            //
> +            cfg.settings
> +          );

Take a look at my first patch (linked above) for an idea of how I'd go about doing this.
