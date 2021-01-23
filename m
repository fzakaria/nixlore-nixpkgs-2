From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: add disableNagMessage
Date: Sat, 23 Jan 2021 23:29:58 +0000
Message-ID: <110633.rc563212549@nixpkgs.nixlore.dev>
In-Reply-To: <110633.patch.3d6389bf5e3b@nixpkgs.nixlore.dev>
References: <110633@nixpkgs.nixlore.dev> <110633.patch.3d6389bf5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110633#discussion_r563212549
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parallel/wrapper.nix b/pkgs/tools/misc/parallel/wrapper.nix
> @@ -2,12 +2,15 @@
>  , perlPackages
>  , extraPerlPackages ?
>      with perlPackages; [ DBI DBDPg DBDSQLite DBDCSV TextCSV ]
> +, disableNagMessage ? false
> +, lib

Nit (sorry): `lib` should be the first input (as noted by https://github.com/nixos/nixpkgs/blob/1ce696fb1d0ce011a19bdfdc495f93e442d23feb/doc/contributing/coding-conventions.xml#L183-L184).
