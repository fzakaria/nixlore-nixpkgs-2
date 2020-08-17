From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Mon, 17 Aug 2020 21:23:46 +0000
Message-ID: <94804.rc471782939@nixpkgs.nixlore.dev>
In-Reply-To: <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.patch.346a1b0ec608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r471782939
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/common.nix
> @@ -0,0 +1,215 @@
> [...]
> +  options.services.hercules-ci-agent = {
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable to run Hercules CI Agent as a system service.
> +
> +        <link xlink:href="https://hercules-ci.com">Hercules CI</link> is a

I tend to prefer the `<link xlink:href="https://hercules-ci.com"\>` links because these will also be visible in the man page.
