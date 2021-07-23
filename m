From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jc: 1.14.4 -> 1.16.0
Date: Fri, 23 Jul 2021 11:21:19 +0000
Message-ID: <131166.rc675492581@nixpkgs.nixlore.dev>
In-Reply-To: <131166.patch.3209d937e0e0@nixpkgs.nixlore.dev>
References: <131166@nixpkgs.nixlore.dev> <131166.patch.3209d937e0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131166#discussion_r675492581
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -4,20 +4,18 @@
> [...]
> -, isPy27
>  , pytestCheckHook
>  }:
>  
>  buildPythonPackage rec {
>    pname = "jc";
> -  version = "1.15.4";
> -  disabled = isPy27;

Min. version is [Python 3.6](https://github.com/kellyjonbrazil/jc/blob/master/setup.py#L20).
