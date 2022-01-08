From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtr-exporter: init at 0.1.0 (3ce854a5)
Date: Sat, 08 Jan 2022 15:15:46 +0000
Message-ID: <153987.rc780677459@nixpkgs.nixlore.dev>
In-Reply-To: <153987.rc780676636@nixpkgs.nixlore.dev>
References: <153987@nixpkgs.nixlore.dev> <153987.rc780676636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153987#discussion_r780677459
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mtr-exporter.nix b/nixos/modules/services/networking/mtr-exporter.nix
> @@ -0,0 +1,79 @@
> [...]
> +        package = mkOption {
> +          type = types.package;
> +          default = pkgs.mtr-exporter;
> +          defaultText = literalExpression "pkgs.mtr-exporter";
> +          description = "Which MTR exporter package to use.";
> +        };
> +
> +        mtrPackage = mkOption {

Yes, a different version or a patched version of `mtr`.
