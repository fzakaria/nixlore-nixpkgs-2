From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stevenblack: init
Date: Thu, 05 Jan 2023 22:18:12 +0000
Message-ID: <169694.rc1062943393@nixpkgs.nixlore.dev>
In-Reply-To: <169694.rc856836789@nixpkgs.nixlore.dev>
References: <169694@nixpkgs.nixlore.dev> <169694.rc856836789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169694#discussion_r1062943393
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stevenblack.nix b/nixos/modules/config/stevenblack.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  hostsPath = "${pkgs.stevenblack-blocklist}/alternates/" + concatStringsSep "-" activatedHosts + "/hosts";
> +in
> +{
> +  options.networking.stevenblack = {
> +    enable = mkEnableOption "Enable the stevenblack hosts file blocklist.";
> +
> +    block = {

i rebased the pr and switched to use enum
