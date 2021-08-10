From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/davical: init
Date: Tue, 10 Aug 2021 12:29:58 +0000
Message-ID: <121406.rc685969905@nixpkgs.nixlore.dev>
In-Reply-To: <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev> <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406#discussion_r685969905
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davical.nix b/nixos/modules/services/web-apps/davical.nix
> @@ -0,0 +1,236 @@
> [...]
> +    };
> +    group = mkOption {
> +      type = types.str;
> +      default = "davical";
> +      description = "DAViCal group on local system";
> +    };
> +    virtualHost = mkOption {
> +      type = types.submodule (import ../web-servers/apache-httpd/vhost-options.nix);

Not `nginx`? Most people in the NixOS community use `nginx` so it is always a bit shocking to me when someone chooses `apache-httpd`.
