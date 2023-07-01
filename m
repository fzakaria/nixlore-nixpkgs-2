From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos/flakeAutoUpgrade: init
Date: Sat, 01 Jul 2023 11:49:49 +0000
Message-ID: <229085.rc1248784386@nixpkgs.nixlore.dev>
In-Reply-To: <229085.patch.fbb32d1e3e94@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev> <229085.patch.fbb32d1e3e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085#discussion_r1248784386
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
> @@ -0,0 +1,306 @@
> [...]
> +                The delay will be chosen between zero and this value.
> +                This value must be a time span in the format specified by
> +                {manpage}`systemd.time(7)`
> +              '';
> +            };
> +
> +            persistent = mkOption {
> +              default = true;

default should be `false` IMHO
