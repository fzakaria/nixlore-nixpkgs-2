From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Fri, 07 Aug 2020 06:12:46 +0000
Message-ID: <94804.rc466841205@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466597354@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466597354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466841205
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
> @@ -0,0 +1,211 @@
> [...]
> +  inherit (lib) mkOption mkIf types filterAttrs literalExample;
> +
> +  cfg =
> +    config.services.hercules-ci-agent;
> +
> +  format = pkgs.formats.toml {};
> +
> +  checkNix =

The patch has been tested since 2.3.4 and has not needed any changes for the total of four releases. It's a patch on the stable branch after all. 
I'd be happy to remove the patching when 2.4 is released. But I wouldn't just assume it's released before NixOS.
