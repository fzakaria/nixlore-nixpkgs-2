From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 22 Jul 2022 09:27:47 +0000
Message-ID: <169116.rc927470586@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r927470586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -12,16 +12,7 @@ let
> [...]
> -
> -    ssh-keygen -q -f mock-hostkey -N ""
> -    sshd -t -f $out -h mock-hostkey
> -  '';
> -
> -  cfg  = config.services.openssh;
> +  _cfg  = config.services.openssh;
>    cfgc = config.programs.ssh;

Can we name those better?
