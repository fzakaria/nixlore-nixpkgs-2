From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/clamav-unofficial-sigs: init at 7.2
Date: Thu, 10 Dec 2020 22:29:14 +0000
Message-ID: <106453.rc540544007@nixpkgs.nixlore.dev>
In-Reply-To: <106453.patch.b26cb68b4781@nixpkgs.nixlore.dev>
References: <106453@nixpkgs.nixlore.dev> <106453.patch.b26cb68b4781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106453#discussion_r540544007
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/clamav-unofficial-sigs.nix b/nixos/modules/services/security/clamav-unofficial-sigs.nix
> @@ -0,0 +1,87 @@
> [...]
> +    extraConfig = mkOption {
> +      type = attrsOf str;
> +      description = "Extra key-value pairs to configure in user.conf";
> +      example = { malwarepatrol_receipt_code = "YOUR-RECEIPT-NUMBER"; };
> +      default = {};
> +    };
> +
> +    extraConfigFiles = mkOption {

Why files and not more config values?
