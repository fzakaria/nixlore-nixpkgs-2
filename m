From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Fri, 03 Feb 2023 12:13:23 +0000
Message-ID: <175000.rc1095735220@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1093695469@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1093695469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1095735220
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +      type = types.int;
> +    };
> +
> +    cluster_name = mkOption {
> +      description = lib.mdDoc "OpenSearch name that identifies your cluster for auto-discovery.";
> +      default = "opensearch";
> +      type = types.str;
> +    };

Alright. I will look after Fosdem :)
