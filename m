From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add opensearch package and module
Date: Thu, 27 Oct 2022 22:02:00 +0000
Message-ID: <197800.rc1007417694@nixpkgs.nixlore.dev>
In-Reply-To: <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
References: <197800@nixpkgs.nixlore.dev> <197800.patch.1c8d7fcedc71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197800#discussion_r1007417694
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +
> +    extraJavaOptions = mkOption {
> +      description = lib.mdDoc "Extra command line options for Java.";
> +      default = [ ];
> +      type = types.listOf types.str;
> +      example = [ "-Djava.net.preferIPv4Stack=true" ];
> +    };
> +

Please keep whitespace somewhat consistent.
