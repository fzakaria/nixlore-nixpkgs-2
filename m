From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: fix systemd defaults for common workflows
Date: Mon, 18 Jul 2022 05:03:22 +0000
Message-ID: <181867.rc922973522@nixpkgs.nixlore.dev>
In-Reply-To: <181867.rc922970301@nixpkgs.nixlore.dev>
References: <181867@nixpkgs.nixlore.dev> <181867.rc922970301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181867#discussion_r922973522
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -300,20 +299,35 @@ in
> [...]
>            "~@cpu-emulation"
> +          "~@module"
> +          "~@mount"
>            "~@obsolete"
> +          "~@raw-io"
> +          "~@reboot"
> +          "~@setdomainname"
> +          "~@sethostname"

Good catch, fixed, thanks!
