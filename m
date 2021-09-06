From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] pythonPackages.openstack: init
Date: Mon, 06 Sep 2021 01:33:48 +0000
Message-ID: <136825.rc702512274@nixpkgs.nixlore.dev>
In-Reply-To: <136825.patch.fb9d2d1cf2f5@nixpkgs.nixlore.dev>
References: <136825@nixpkgs.nixlore.dev> <136825.patch.fb9d2d1cf2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825#discussion_r702512274
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
> @@ -1,20 +0,0 @@
> [...]
> -  doCheck = false;
> -
> -  meta = with lib; {
> -    homepage = "http://docs.openstack.org/developer/pbr/";
> -    license = licenses.asl20;
> -    description = "Python Build Reasonableness";
> -  };
> -}

Removing/replacing the package needs an explanation.
