From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.toolz: 0.10.0 -> 0.11.1
Date: Fri, 30 Oct 2020 04:53:08 +0000
Message-ID: <101363.rc514857330@nixpkgs.nixlore.dev>
In-Reply-To: <101363.rc514377951@nixpkgs.nixlore.dev>
References: <101363@nixpkgs.nixlore.dev> <101363.rc514377951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101363#discussion_r514857330
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/toolz/default.nix b/pkgs/development/python-modules/toolz/default.nix
> @@ -6,18 +6,16 @@
>  
>  buildPythonPackage rec {
>    pname = "toolz";
> -  version = "0.10.0";
> +  version = "0.11.1";

pinning of the python 2 package should probably be a separate commit from the bump. that way if we need to revert, we don't remove the python2 version as well
