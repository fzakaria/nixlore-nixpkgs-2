From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ferretdb: init
Date: Sun, 15 Oct 2023 00:53:23 +0000
Message-ID: <231138.rc1359693816@nixpkgs.nixlore.dev>
In-Reply-To: <231138.rc1359668135@nixpkgs.nixlore.dev>
References: <231138@nixpkgs.nixlore.dev> <231138.rc1359668135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231138#discussion_r1359693816
X-GitHub-Login: camillemndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/ferretdb.nix b/nixos/modules/services/databases/ferretdb.nix
> @@ -0,0 +1,79 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.ferretdb;
> +in
> +{
> +
> +  meta.maintainers = with lib.maintainers; [ julienmalka camillemndn ];

Yes, we worked together on the first draft of this PR ☺️
