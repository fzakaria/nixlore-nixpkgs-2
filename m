From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 06 Feb 2022 10:14:25 +0000
Message-ID: <143134.rc800157345@nixpkgs.nixlore.dev>
In-Reply-To: <143134.rc800099438@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev> <143134.rc800099438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#discussion_r800157345
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -333,6 +333,7 @@
>    ./services/databases/hbase.nix
>    ./services/databases/influxdb.nix
>    ./services/databases/influxdb2.nix
> +  ./services/databases/kanidm.nix

pam is in `modules/security` and openldap is in `modules/databases`, I think both directories are fitting.
