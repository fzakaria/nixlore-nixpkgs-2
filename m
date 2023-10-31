From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Tue, 31 Oct 2023 08:42:54 +0000
Message-ID: <224611.rc1377231127@nixpkgs.nixlore.dev>
In-Reply-To: <224611.rc1376773643@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.rc1376773643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1377231127
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
> @@ -5,75 +5,123 @@ with lib;
> [...]
> -    zookeeper = mkOption {
> -      description = lib.mdDoc "Zookeeper connection string";
> -      default = "localhost:2181";
> -      type = types.str;
> +    formatLogDirs = mkOption {
> +      description = lib.mdDoc ''
> +        Whether to format log dirs in KRaft mode if all log dirs are
> +        unformatted, ie. they contain no meta.properties.

Done
