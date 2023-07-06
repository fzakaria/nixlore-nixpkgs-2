From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Thu, 06 Jul 2023 07:13:33 +0000
Message-ID: <201562.rc1254030936@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1054988954@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1054988954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1254030936
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery/default.nix b/nixos/modules/services/monitoring/osquery/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +          };
> +          logger_path = mkOption {
> +            default = "/var/log/osquery";
> +            description = mdDoc "Base directory used for logging.";
> +            type = path;
> +          };
> +          pidfile = mkOption {
> +            default = "/var/osquery/osqueryd.pidfile";

It's now in `/run/osquery/osqueryd.pid`.
