From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] amaranth{,-soc,-boards}: update and rename from nmigen, glasgow: unstable-2021-03-02 -> unstable-2021-12-12
Date: Mon, 10 Jan 2022 10:05:36 +0000
Message-ID: <153163.rc781042252@nixpkgs.nixlore.dev>
In-Reply-To: <153163.patch.e5fb34c7dffa@nixpkgs.nixlore.dev>
References: <153163@nixpkgs.nixlore.dev> <153163.patch.e5fb34c7dffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153163#discussion_r781042252
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -62,6 +62,9 @@ mapAliases ({
>    Keras = keras; # added 2021-11-25
>    lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
>    MechanicalSoup = mechanicalsoup; # added 2021-06-01
> +  nmigen-boards = amaranth-boards; # added 2022-01-02
> +  nmigen = amaranth; # added 2022-01-02
> +  nmigen-soc = amaranth-soc; # added 2022-01-02

nMigen is our registered trademark and those aliases arguably constitute infringement.
