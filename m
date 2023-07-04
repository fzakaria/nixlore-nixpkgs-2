From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Tue, 04 Jul 2023 13:39:32 +0000
Message-ID: <241313.rc1252045195@nixpkgs.nixlore.dev>
In-Reply-To: <241313.rc1251863919@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev> <241313.rc1251863919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#discussion_r1252045195
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6455,6 +6455,10 @@ self: super: with self; {
>  
>    mohawk = callPackage ../development/python-modules/mohawk { };
>  
> +  molecule = callPackage ../development/python-modules/molecule { };

Molecule plugins use it as library
