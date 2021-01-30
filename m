From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 30 Jan 2021 19:19:02 +0000
Message-ID: <109393.rc567301135@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc564063247@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc564063247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567301135
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  ### interface
> +
> +  options = {
> +    services.bee-clef = {
> +      enable = mkEnableOption "clef external signer instance for Ethereum Swarm Bee";
> +
> +      data-dir = mkOption {

ok, renamed this one to dataDir and passwordFile
