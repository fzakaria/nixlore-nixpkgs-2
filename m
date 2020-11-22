From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Sun, 22 Nov 2020 18:44:01 +0000
Message-ID: <103138.rc528387416@nixpkgs.nixlore.dev>
In-Reply-To: <103138.patch.60b730fd944b@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.patch.60b730fd944b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r528387416
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
> @@ -0,0 +1,265 @@
> [...]
> +          enable = true;
> +          configs = [
> +            pleroma-conf
> +          ];
> +        };
> +        postgresql = {
> +          enable = true;
> +          package = pkgs.postgresql_12;

Was the default postgresql version not enough?
