From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Wed, 26 Apr 2023 22:55:38 +0000
Message-ID: <215001.rc1178470363@nixpkgs.nixlore.dev>
In-Reply-To: <215001.rc1148543956@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.rc1148543956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1178470363
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3725,6 +3725,8 @@ self: super: with self; {
>  
>    fusepy = callPackage ../development/python-modules/fusepy { };
>  
> +  fusesoc = callPackage ../development/python-modules/fusesoc { };

A user of the application shouldn't care what version of the language the application is using.  all-packages.nix is the right place for this.

[Relevant manual section](https://nixos.org/manual/nixpkgs/unstable/#contributing)
