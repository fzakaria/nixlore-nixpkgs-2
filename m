From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Tue, 29 Sep 2020 19:07:17 +0000
Message-ID: <98917.rc496972700@nixpkgs.nixlore.dev>
In-Reply-To: <98917.rc496921492@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.rc496921492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r496972700
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +
> +      logDir = mkOption {
> +        type = types.str;
> +        default = "/var/log/klipper";
> +        description = "Log directory of the daemon.";
> +      };
> +    };

Done, I removed the `-l` argument in `ExecStart` and now it logs to stdout.
