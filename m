From: "evanrelf" <evanrelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/self-deploy: init
Date: Wed, 28 Apr 2021 17:04:45 +0000
Message-ID: <120940.rc622375516@nixpkgs.nixlore.dev>
In-Reply-To: <120940.rc621851591@nixpkgs.nixlore.dev>
References: <120940@nixpkgs.nixlore.dev> <120940.rc621851591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120940#discussion_r622375516
X-GitHub-Login: evanrelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +      description = ''
> +      The schedule on which to run the `self-deploy` service. Format
> +      specified by `systemd.time 7`.
> +
> +      This value can also be a list of `systemd.time 7` formatted
> +      strings, in which case the service will be started on multiple
> +      schedules.

Ah okay, then disregard my comment 👍
