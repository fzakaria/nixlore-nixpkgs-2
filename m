From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: 14.2.10 -> 15.2.4
Date: Mon, 13 Jul 2020 08:59:26 +0000
Message-ID: <92791.rc453499273@nixpkgs.nixlore.dev>
In-Reply-To: <92791.rc453189098@nixpkgs.nixlore.dev>
References: <92791@nixpkgs.nixlore.dev> <92791.rc453189098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92791#discussion_r453499273
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -83,27 +103,30 @@ let
> [...]
> +    ps.dateutil
> +    ps.jsonpatch
>      ps.pecan
>      ps.prettytable
>      ps.pyjwt
>      ps.webob
>      ps.bcrypt
> +    ps.scipy_1_3

No go with `pythonPackages37` -- and with `pythonPackages36` I run into dependency hell with a load of other deps. I'm inclined to keep this solution. I've added the issue links inline, PTAL. :smile:
