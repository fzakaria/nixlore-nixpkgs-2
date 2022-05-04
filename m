From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phosh: add Phosh, the Phone Shell
Date: Wed, 04 May 2022 04:33:42 +0000
Message-ID: <153940.rc864449725@nixpkgs.nixlore.dev>
In-Reply-To: <153940.rc820089149@nixpkgs.nixlore.dev>
References: <153940@nixpkgs.nixlore.dev> <153940.rc820089149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153940#discussion_r864449725
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
> @@ -0,0 +1,73 @@
> [...]
> +        ExecStart = "${cfg.package}/bin/phosh";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        PAMName = "login";
> +        WorkingDirectory = "~";
> +        Restart = "always";
> +
> +        TTYPath = "/dev/tty7";

For some reason journalctl doesn't show anything anymore for me when running this, could this be related?
