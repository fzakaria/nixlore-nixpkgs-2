From: "ruby0b" <ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload-ng: init at 0.5.0b3.dev72
Date: Wed, 24 May 2023 15:50:08 +0000
Message-ID: <233100.rc1204425973@nixpkgs.nixlore.dev>
In-Reply-To: <233100.rc1203797838@nixpkgs.nixlore.dev>
References: <233100@nixpkgs.nixlore.dev> <233100.rc1203797838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233100#discussion_r1204425973
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7625,6 +7627,8 @@ self: super: with self; {
>  
>    pylddwrap = callPackage ../development/python-modules/pylddwrap { };
>  
> +  pyload-ng = callPackage ../development/python-modules/pyload-ng { };

makes sense, it isn't really usable as a library anyway I think
