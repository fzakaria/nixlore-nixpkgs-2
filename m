From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeek: 4.2.2 -> 5.1.2
Date: Sat, 07 Jan 2023 21:07:05 +0000
Message-ID: <180653.rc1064047190@nixpkgs.nixlore.dev>
In-Reply-To: <180653.rc1061761177@nixpkgs.nixlore.dev>
References: <180653@nixpkgs.nixlore.dev> <180653.rc1061761177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180653#discussion_r1064047190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/zeek/broker/default.nix b/pkgs/applications/networking/ids/zeek/broker/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    repo = "broker";
> +    rev = "v${version}";
> +    hash = "sha256-9bTolThzxjMDxBseXsda/6WvOLclbOciJ7TXQd6tc/Q=";
> +  };
> +  postUnpack = ''
> +    rmdir ''${sourceRoot}/cmake ''${sourceRoot}/3rdparty
> +    ln -s ${src-cmake} ''${sourceRoot}/cmake
> +    ln -s ${src-3rdparty} ''${sourceRoot}/3rdparty

hmmm, then maybe keep it like it is.
