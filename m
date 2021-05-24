From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml csvtool: init at 2.4
Date: Mon, 24 May 2021 20:21:28 +0000
Message-ID: <122855.rc638248193@nixpkgs.nixlore.dev>
In-Reply-To: <122855.rc637051885@nixpkgs.nixlore.dev>
References: <122855@nixpkgs.nixlore.dev> <122855.rc637051885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122855#discussion_r638248193
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -230,6 +230,8 @@ let
>  
>      csv-lwt = callPackage ../development/ocaml-modules/csv/lwt.nix { };
>  
> +    csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };

It depends on `buildDunePackage`, I kept it here so that `callPackage` find all the scope.
