From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 17:23:09 +0000
Message-ID: <108055.rc634601812@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc633967745@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc633967745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634601812
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = "Open ports in the firewall for Pi-hole FTL.";
> +    };
> +
> +    config = mkOption {

Do you have any examples of this setup? I can't seem to find a good one in nixpkgs.
