From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dendrite: custom "package" option and upload dir bugfix
Date: Tue, 27 Jun 2023 09:32:33 +0000
Message-ID: <199247.rc1243430280@nixpkgs.nixlore.dev>
In-Reply-To: <199247.patch.88b9d57d8bc2@nixpkgs.nixlore.dev>
References: <199247@nixpkgs.nixlore.dev> <199247.patch.88b9d57d8bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199247#discussion_r1243430280
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/dendrite.nix b/nixos/modules/services/matrix/dendrite.nix
> @@ -171,7 +178,7 @@ in
>            };
>            base_path = lib.mkOption {
>              type = lib.types.str;
> -            default = "${workingDir}/media_store";
> +            default = "${mediaStore}";

Why not leave this inline as it was?
