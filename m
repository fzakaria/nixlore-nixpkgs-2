From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: init elixir_ls 0.7.0
Date: Sat, 10 Apr 2021 14:14:10 +0000
Message-ID: <118950.rc611050015@nixpkgs.nixlore.dev>
In-Reply-To: <118950.patch.5bd81e6d7ab8@nixpkgs.nixlore.dev>
References: <118950@nixpkgs.nixlore.dev> <118950.patch.5bd81e6d7ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118950#discussion_r611050015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11586,7 +11586,8 @@ in
>    inherit (beam.interpreters)
>      erlang erlangR23 erlangR22 erlangR21 erlangR20 erlangR19 erlangR18
>      erlang_odbc erlang_javac erlang_odbc_javac erlang_basho_R16B02
> -    elixir elixir_1_11 elixir_1_10 elixir_1_9 elixir_1_8 elixir_1_7;
> +    elixir elixir_1_11 elixir_1_10 elixir_1_9 elixir_1_8 elixir_1_7
> +    elixir_ls;

This should be done automatically for all packages because we don't want to maintain a list of packages here.
