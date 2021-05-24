From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml csvtool: init at 2.4
Date: Mon, 24 May 2021 20:45:00 +0000
Message-ID: <122855.rc638259820@nixpkgs.nixlore.dev>
In-Reply-To: <122855.rc637051885@nixpkgs.nixlore.dev>
References: <122855@nixpkgs.nixlore.dev> <122855.rc637051885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122855#discussion_r638259820
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -230,6 +230,8 @@ let
>  
>      csv-lwt = callPackage ../development/ocaml-modules/csv/lwt.nix { };
>  
> +    csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };

I’ve just pushed what I meant. Feel free to drop my commit if you don’t like it.
