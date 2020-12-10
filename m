From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Thu, 10 Dec 2020 22:28:27 +0000
Message-ID: <106453.rc540543654@nixpkgs.nixlore.dev>
In-Reply-To: <106453.patch.b26cb68b4781@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.patch.b26cb68b4781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r540543654
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/clamav-unofficial-sigs.nix b/nixos/modules/services/security/clamav-unofficial-sigs.nix
> @@ -0,0 +1,87 @@
> [...]
> +      type = str;
> +      description = "User to run systemd service under";
> +      default = "clamav";
> +    };
> +
> +    group = mkOption {
> +      type = str;
> +      description = "Group to run systemd service under. Should be the same as used by clamav in order to allow this service access to the clamav database.";

If it should be the same why provide an option?
