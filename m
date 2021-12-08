From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dave: init
Date: Wed, 08 Dec 2021 02:01:41 +0000
Message-ID: <149102.rc764494496@nixpkgs.nixlore.dev>
In-Reply-To: <149102.patch.6a07fe2f2935@nixpkgs.nixlore.dev>
References: <149102@nixpkgs.nixlore.dev> <149102.patch.6a07fe2f2935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149102#discussion_r764494496
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/dave.nix b/nixos/modules/services/network-filesystems/dave.nix
> @@ -0,0 +1,143 @@
> [...]
> +          serviceConfig = {
> +            ExecStart = "${pkgs.dave}/bin/dave";
> +            WorkingDirectory = workDir;
> +
> +            User = cfg.user;
> +            Group = cfg.group;
> +
> +            CapabilityBoundingSet = "";

Are these sandboxing options from trial & error? Or did you find them suggested somewhere?

For bonus points... did you want to contribute a `systemd` service to the upstream repo?
