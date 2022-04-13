From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Wed, 13 Apr 2022 17:03:32 +0000
Message-ID: <153072.rc849708499@nixpkgs.nixlore.dev>
In-Reply-To: <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev> <153072.patch.63686e66b744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#discussion_r849708499
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/nomachine.nix b/nixos/modules/services/admin/nomachine.nix
> @@ -0,0 +1,314 @@
> [...]
> +  options.services.nxserver = with lib; {
> +    enable = mkEnableOption "the NoMachine remote desktop server";
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to open port 4000 in the firewall.

The port can be different of 4000
