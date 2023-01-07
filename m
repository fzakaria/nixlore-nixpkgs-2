From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lookatme: reintroduce at 2.5.0
Date: Sat, 07 Jan 2023 01:03:12 +0000
Message-ID: <209302.rc1063923415@nixpkgs.nixlore.dev>
In-Reply-To: <209302@nixpkgs.nixlore.dev>
References: <209302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209302#discussion_r1063923415
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "marshmallow";
> -  version = "3.16.0";

Is it okay to just update this? It might break other packages...
