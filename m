From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.datatable: 0.10.1 -> 0.11.0, fix build
Date: Sun, 27 Sep 2020 16:15:44 +0000
Message-ID: <98688.rc495588680@nixpkgs.nixlore.dev>
In-Reply-To: <98688.rc495583501@nixpkgs.nixlore.dev>
References: <98688@nixpkgs.nixlore.dev> <98688.rc495583501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98688#discussion_r495588680
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
> @@ -1,45 +1,59 @@
> [...]
> -  version = "0.10.1";
> +  version = "0.11.0";
>    disabled = pythonOlder "3.5";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "3ce5257c0c4afa96e2b14ca47a0aaf73add195b11de48f4adda50b5ede927436";
> +    sha256 = "1fvnval1gy38vx5jab9s5my07nj65msgmn4nwad2xxq03rqh5ihr";

ok - guess it's good for visibility.
