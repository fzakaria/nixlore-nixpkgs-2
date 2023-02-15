From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 15 Feb 2023 16:40:26 +0000
Message-ID: <175000.rc1107375805@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1107337090@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1107337090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1107375805
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,244 @@
> [...]
> +    name = loggingConfigFilename;
> +    text = cfg.logging;
> +  };
> +in
> +{
> +
> +  options.services.opensearch = {
> +    enable = mkEnableOption "OpenSearch";

looks now good :)
