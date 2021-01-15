From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 15 Jan 2021 10:39:04 +0000
Message-ID: <109393.rc558221186@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc557810926@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc557810926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r558221186
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -0,0 +1,166 @@
> [...]
> +    };
> +  };
> +
> +  ### implementation
> +
> +#  config = mkIf cfg.enable {
> +  config = {
> +    systemd.services.bee =

note that all aspects of the bee configuration can be provided through command line arguments.
