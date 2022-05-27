From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Fri, 27 May 2022 15:31:42 +0000
Message-ID: <174956.rc883724845@nixpkgs.nixlore.dev>
In-Reply-To: <174956.patch.8dcba104aa32@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev> <174956.patch.8dcba104aa32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#discussion_r883724845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/new-lg4ff/default.nix b/pkgs/os-specific/linux/new-lg4ff/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ######### implementations
> +  # boot = {
> +  #   extraModulePackages = [ new-lg4ff.out ];
> +  #   kernelModules = [ "hid-logitech-new" ];
> +  #   extraModprobeConfig = ''
> +  #     option hid-logitech-new
> +  #   '';
> +  # };

That should be a module.
