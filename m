From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 05 Jul 2023 15:40:21 +0000
Message-ID: <201562.rc1253301154@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028273601@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028273601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253301154
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,77 @@
> [...]
> +      '';
> +      example = {
> +        options.utc = false;
> +      };
> +      type = types.attrs;
> +    };
> +
> +    flagfile = mkOption {

I resolve this discussion since @znewman01 approved the MR.
