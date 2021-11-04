From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/hadoop: Add HA services and HTTPFS
Date: Thu, 04 Nov 2021 05:25:26 +0000
Message-ID: <144239.rc742547912@nixpkgs.nixlore.dev>
In-Reply-To: <144239.patch.57225575dfa9@nixpkgs.nixlore.dev>
References: <144239@nixpkgs.nixlore.dev> <144239.patch.57225575dfa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144239#discussion_r742547912
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/hadoop/hdfs.nix b/nixos/modules/services/cluster/hadoop/hdfs.nix
> @@ -34,34 +37,54 @@ in
> [...]
> +      enable = mkEnableOption "Whether to run the HDFS JournalNode";
>        inherit restartIfChanged;
>        openFirewall = mkOption {
>          type = types.bool;
>          default = true;
>          description = ''
> -          Open firewall ports for datanode
> +          Open firewall ports for journalnode

Which ones?
