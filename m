From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/distccd: init
Date: Sun, 22 Aug 2021 06:06:48 +0000
Message-ID: <135182.rc693448042@nixpkgs.nixlore.dev>
In-Reply-To: <135182.patch.58a40e05b2cd@nixpkgs.nixlore.dev>
References: <135182@nixpkgs.nixlore.dev> <135182.patch.58a40e05b2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135182#discussion_r693448042
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/distccd.nix b/nixos/modules/services/development/distccd.nix
> @@ -0,0 +1,138 @@
> [...]
> +        '';
> +      };
> +
> +      maxJobs = mkOption {
> +        type = types.nullOr types.int;
> +        default = null;
> +        description = ''
> +          Maximum number of tasks distccd shoudl execute at any time.

Typo: shoudl -> should
